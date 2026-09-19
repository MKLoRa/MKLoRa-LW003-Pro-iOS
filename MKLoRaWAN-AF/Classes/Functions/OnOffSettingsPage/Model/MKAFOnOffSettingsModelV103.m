//
//  MKAFOnOffSettingsModelV103.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/11/4.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFOnOffSettingsModelV103.h"

#import "MKMacroDefines.h"

#import "MKAFConnectModel.h"

#import "MKAFInterface.h"
#import "MKAFInterface+MKAFConfig.h"

@interface MKAFOnOffSettingsModelV103 ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKAFOnOffSettingsModelV103

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readOFFByButton]) {
            [self operationFailedBlockWithMsg:@"Read OFF By Button Error" block:failedBlock];
            return;
        }
        if (![self readShutDownPayload]) {
            [self operationFailedBlockWithMsg:@"Read Shut-Down Payload Error" block:failedBlock];
            return;
        }
        if (![self readAutoPowerOn]) {
            [self operationFailedBlockWithMsg:@"Read Auto Power-on Error" block:failedBlock];
            return;
        }
        if (![self readPowerType]) {
            [self operationFailedBlockWithMsg:@"Read Power Type Error" block:failedBlock];
            return;
        }
        if ([[MKAFConnectModel shared].deviceType isEqualToString:@"20"]) {
            //LW003-B PRO-C
            if (![self readChargePriority]) {
                [self operationFailedBlockWithMsg:@"Read Charge Priority Error" block:failedBlock];
                return;
            }
            if (![self readMinBatteryLevel]) {
                [self operationFailedBlockWithMsg:@"Read Min Battery Level Error" block:failedBlock];
                return;
            }
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self configOffByButton]) {
            [self operationFailedBlockWithMsg:@"Config OFF By Button Error" block:failedBlock];
            return;
        }
        if (![self configShutDownPayload]) {
            [self operationFailedBlockWithMsg:@"Config Shut-Down Payload Error" block:failedBlock];
            return;
        }
        if (![self configAutoPowerOn]) {
            [self operationFailedBlockWithMsg:@"Config Auto Power-on Error" block:failedBlock];
            return;
        }
        if (![self configPowerType]) {
            [self operationFailedBlockWithMsg:@"Config Power Type Error" block:failedBlock];
            return;
        }
        if ([[MKAFConnectModel shared].deviceType isEqualToString:@"20"]) {
            //LW003-B PRO-C
            if (![self configChargePriority]) {
                [self operationFailedBlockWithMsg:@"Config Charge Priority Error" block:failedBlock];
                return;
            }
            if (![self configMinBatteryLevel]) {
                [self operationFailedBlockWithMsg:@"Config Min Battery Level Error" block:failedBlock];
                return;
            }
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface

- (BOOL)readOFFByButton {
    __block BOOL success = NO;
    [MKAFInterface af_readTurnOffDeviceByButtonStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.offByButton = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configOffByButton {
    __block BOOL success = NO;
    [MKAFInterface af_configTurnOffDeviceByButtonStatus:self.offByButton sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readShutDownPayload {
    __block BOOL success = NO;
    [MKAFInterface af_readShutDownPayloadStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.shutDown = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configShutDownPayload {
    __block BOOL success = NO;
    [MKAFInterface af_configShutDownPayloadStatus:self.shutDown sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readAutoPowerOn {
    __block BOOL success = NO;
    [MKAFInterface af_readAutoPowerOnAfterChargingWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.autoPowerOn = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAutoPowerOn {
    __block BOOL success = NO;
    [MKAFInterface af_configAutoPowerOnAfterCharging:self.autoPowerOn sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - 新增接口

- (BOOL)readPowerType {
    __block BOOL success = NO;
    [MKAFInterface af_readDCPortPowerTypeWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.powerType = [returnData[@"result"][@"type"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPowerType {
    __block BOOL success = NO;
    [MKAFInterface af_configDCPortPowerType:(mk_af_dcPortPowerType)self.powerType sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readChargePriority {
    __block BOOL success = NO;
    [MKAFInterface af_readChargingPriorityWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.chargePriority = [returnData[@"result"][@"priority"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configChargePriority {
    __block BOOL success = NO;
    [MKAFInterface af_configChargingPriority:(mk_af_charingPriority)self.chargePriority sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readMinBatteryLevel {
    __block BOOL success = NO;
    [MKAFInterface af_readMinBatteryLevelWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.minBatteryLevel = [returnData[@"result"][@"level"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configMinBatteryLevel {
    __block BOOL success = NO;
    [MKAFInterface af_configMinBatteryLevel:(mk_af_minBatteryLevel)self.minBatteryLevel sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"BleSettingsParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    });
}

#pragma mark - getter

- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("BleSettingsQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
