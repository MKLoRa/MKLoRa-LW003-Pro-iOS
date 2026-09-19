//
//  MKAFConnectModel.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/19.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFConnectModel.h"

#import <CoreBluetooth/CoreBluetooth.h>

#import "MKMacroDefines.h"

#import "MKAFSDK.h"

@interface MKAFConnectModel ()

@property (nonatomic, strong)dispatch_queue_t connectQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

/// 设备连接的时候是否需要密码
@property (nonatomic, assign)BOOL hasPassword;

@property (nonatomic, copy)NSString *deviceType;

@property (nonatomic, assign)BOOL isV103Later;

@end

@implementation MKAFConnectModel

+ (MKAFConnectModel *)shared {
    static MKAFConnectModel *connectModel = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (!connectModel) {
            connectModel = [MKAFConnectModel new];
        }
    });
    return connectModel;
}

#pragma mark - public method

- (void)connectDevice:(CBPeripheral *)peripheral
             password:(NSString *)password
           deviceType:(NSString *)deviceType
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.connectQueue, ^{
        NSDictionary *dic = @{};
        if (ValidStr(password) && password.length == 8) {
            //有密码登录
            dic = [self connectDevice:peripheral password:password];
            self.hasPassword = YES;
        }else {
            //免密登录
            dic = [self connectDevice:peripheral];
            self.hasPassword = NO;
        }
         
        if (![dic[@"success"] boolValue]) {
            [self operationFailedMsg:dic[@"msg"] completeBlock:failedBlock];
            return ;
        }
        if (![self configDate]) {
            [self operationFailedMsg:@"Config Date Error" completeBlock:failedBlock];
            return;
        }
        if (![self readFirmware]) {
            [self operationFailedMsg:@"Read Firmware Error" completeBlock:failedBlock];
            return;
        }
        self.deviceType = deviceType;
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (NSDictionary *)connectDevice:(CBPeripheral *)peripheral password:(NSString *)password {
    __block NSDictionary *connectResult = @{};
    [[MKAFCentralManager shared] connectPeripheral:peripheral password:password sucBlock:^(CBPeripheral * _Nonnull peripheral) {
        connectResult = @{
            @"success":@(YES),
        };
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        connectResult = @{
            @"success":@(NO),
            @"msg":SafeStr(error.userInfo[@"errorInfo"]),
        };
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return connectResult;
}

- (NSDictionary *)connectDevice:(CBPeripheral *)peripheral {
    __block NSDictionary *connectResult = @{};
    [[MKAFCentralManager shared] connectPeripheral:peripheral sucBlock:^(CBPeripheral * _Nonnull peripheral) {
        connectResult = @{
            @"success":@(YES),
        };
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        connectResult = @{
            @"success":@(NO),
            @"msg":SafeStr(error.userInfo[@"errorInfo"]),
        };
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return connectResult;
}

- (BOOL)configDate {
    __block BOOL success = NO;
    long long recordTime = [[NSDate date] timeIntervalSince1970];
    [MKAFInterface af_configDeviceTime:recordTime sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFirmware {
    __block BOOL success = NO;
    [MKAFInterface af_readFirmwareWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSString *firmware = returnData[@"result"][@"firmware"];
        self.isV103Later = [self isFirmwareVersion:firmware newerThan:@"1.0.3"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedMsg:(NSString *)msg completeBlock:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        [[MKAFCentralManager shared] disconnect];
        if (block) {
            NSError *error = [[NSError alloc] initWithDomain:@"connectDevice"
                                                        code:-999
                                                    userInfo:@{@"errorInfo":SafeStr(msg)}];
            block(error);
        }
    });
}

- (BOOL)isFirmwareVersion:(NSString *)firmware newerThan:(NSString *)targetVersion {
    // 1. 去掉前缀 "V" 和空格，只保留数字和点
    NSString *versionStr = [firmware stringByReplacingOccurrencesOfString:@"V" withString:@""];
    versionStr = [versionStr stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    
    NSArray<NSString *> *currentParts = [versionStr componentsSeparatedByString:@"."];
    NSArray<NSString *> *targetParts  = [targetVersion componentsSeparatedByString:@"."];
    
    NSUInteger maxCount = MAX(currentParts.count, targetParts.count);
    
    for (NSUInteger i = 0; i < maxCount; i++) {
        NSInteger current = (i < currentParts.count) ? [currentParts[i] integerValue] : 0;
        NSInteger target  = (i < targetParts.count)  ? [targetParts[i]  integerValue] : 0;
        
        if (current > target) return YES;
        if (current < target) return NO;
    }
    return NO; // 相等，不算“之后”
}

#pragma mark - getter
- (dispatch_queue_t)connectQueue {
    if (!_connectQueue) {
        _connectQueue = dispatch_queue_create("com.moko.connectQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _connectQueue;
}

- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

@end
