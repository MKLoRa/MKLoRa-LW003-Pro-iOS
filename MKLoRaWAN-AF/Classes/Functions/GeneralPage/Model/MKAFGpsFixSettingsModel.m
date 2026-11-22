//
//  MKAFGpsFixSettingsModel.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKAFGpsFixSettingsModel.h"

#import "MKMacroDefines.h"

#import "MKAFInterface.h"
#import "MKAFInterface+MKAFConfig.h"

#import "MKAFPeriodicReportSettingModel.h"
#import "MKAFTimingReportSettingModel.h"
#import "MKAFMotionReportSettingModel.h"
#import "MKLoRaMotionModeController.h"

#import "MKLoRaPeriodicReportSettingController.h"
#import "MKLoRaTimingReportSettingController.h"

@interface MKAFGpsFixSettingsModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKAFGpsFixSettingsModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readGpsFixStrategy]) {
            [self operationFailedBlockWithMsg:@"Read Gps Fix Strategy Error" block:failedBlock];
            return;
        }
        if (![self readTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Positioning Timeout Error" block:failedBlock];
            return;
        }
        if (![self readPDOP]) {
            [self operationFailedBlockWithMsg:@"Read PDOP Error" block:failedBlock];
            return;
        }
        if (![self readGpsMode]) {
            [self operationFailedBlockWithMsg:@"Read GPS Extreme Mode Error" block:failedBlock];
            return;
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
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configGpsFixStrategy]) {
            [self operationFailedBlockWithMsg:@"Config Gps Fix Strategy Error" block:failedBlock];
            return;
        }
        if (![self configTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Positioning Timeout Error" block:failedBlock];
            return;
        }
        if (![self configPDOP]) {
            [self operationFailedBlockWithMsg:@"Config PDOP Error" block:failedBlock];
            return;
        }
        if (![self configGpsMode]) {
            [self operationFailedBlockWithMsg:@"Config GPS Extreme Mode Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readGpsFixStrategy {
    __block BOOL success = NO;
    [MKAFInterface af_readGpsFixStrategyWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.strategy = [returnData[@"result"][@"mode"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configGpsFixStrategy {
    __block BOOL success = NO;
    [MKAFInterface af_configGpsFixStrategy:self.strategy sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTimeout {
    __block BOOL success = NO;
    [MKAFInterface af_readGPSFixPositioningTimeoutWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.timeout = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTimeout {
    __block BOOL success = NO;
    [MKAFInterface af_configGPSFixPositioningTimeout:[self.timeout integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readPDOP {
    __block BOOL success = NO;
    [MKAFInterface af_readGPSFixPDOPWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.pdop = returnData[@"result"][@"pdop"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configPDOP {
    __block BOOL success = NO;
    [MKAFInterface af_configGPSFixPDOP:[self.pdop integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readGpsMode {
    __block BOOL success = NO;
    [MKAFInterface af_readGpsExtremeModeWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.gpsExtremeMode = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configGpsMode {
    __block BOOL success = NO;
    [MKAFInterface af_configGPSExtremeMode:self.gpsExtremeMode sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - MKLoRaGpsFixSettingsPageProtocol

- (NSArray <UIViewController *> *)gpsFixSettingsPageReportViewControllers {
    MKLoRaPeriodicReportSettingController *periodicVC = [[MKLoRaPeriodicReportSettingController alloc] init];
    periodicVC.protocol = [[MKAFPeriodicReportSettingModel alloc] init];

    MKLoRaTimingReportSettingController *timingVC = [[MKLoRaTimingReportSettingController alloc] init];
    timingVC.protocol = [[MKAFTimingReportSettingModel alloc] init];

    MKLoRaMotionModeController *motionVC = [[MKLoRaMotionModeController alloc] init];
    motionVC.protocol = [[MKAFMotionReportSettingModel alloc] init];

    return @[periodicVC, timingVC, motionVC];
}

- (UIImage *)gpsFixSettingsPageSaveIcon {
    return LOADICON(@"MKLoRaWAN-AF", @"MKAFGpsFixSettingsModel", @"af_slotSaveIcon@2x.png");
}

- (UIFont *)gpsFixSettingsPageNavTitleFont {
    return MKFont(13.f);
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"GeneralSettingsParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.timeout) || [self.timeout integerValue] < 30 || [self.timeout integerValue] > 600) {
        return NO;
    }
    if (!ValidStr(self.pdop) || [self.pdop integerValue] < 5 || [self.pdop integerValue] > 100) {
        return NO;
    }
    return YES;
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
        _readQueue = dispatch_queue_create("GPSFixFunctionSettingsQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
