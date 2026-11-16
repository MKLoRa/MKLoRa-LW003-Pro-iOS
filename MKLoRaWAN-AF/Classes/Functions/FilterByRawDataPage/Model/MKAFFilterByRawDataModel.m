//
//  MKAFFilterByRawDataModel.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAFFilterByRawDataModel.h"

#import <UIKit/UIKit.h>

#import "MKMacroDefines.h"

#import "MKFilterByBeaconController.h"
#import "MKFilterByUIDController.h"
#import "MKFilterByURLController.h"
#import "MKFilterByTLMController.h"
#import "MKFilterByBXPButtonController.h"
#import "MKFilterByBXPTagController.h"
#import "MKFilterByPirController.h"
#import "MKFilterByTofController.h"
#import "MKFilterByNanoController.h"
#import "MKFilterByOtherController.h"

#import "MKAFInterface.h"
#import "MKAFInterface+MKAFConfig.h"

#import "MKAFConnectModel.h"

#import "MKAFFilterByBeaconModel.h"
#import "MKAFFilterByUIDModel.h"
#import "MKAFFilterByURLModel.h"
#import "MKAFFilterByTLMModel.h"
#import "MKAFFilterByBXPButtonModel.h"
#import "MKAFFilterByBXPTagModel.h"
#import "MKAFFilterByPirModel.h"
#import "MKAFFilterByTofModel.h"
#import "MKAFFilterByNanoBeaconModel.h"
#import "MKAFFilterByOtherModel.h"

@interface MKAFFilterByRawDataModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKAFFilterByRawDataModel

- (instancetype)init {
    self = [super init];
    if (self) {
        _pageTitle = @"Filter by Raw Data";
    }
    return self;
}

#pragma mark - MKAFFilterByRawDataProtocol

- (NSArray<NSNumber *> *)supportedRawDataTypesForSection2 {
    if ([MKAFConnectModel shared].isV103Later) {
        return @[@(mk_filterByRawDataType_BXPButton),
                 @(mk_filterByRawDataType_BXPTag),
                 @(mk_filterByRawDataType_TOF),
                 @(mk_filterByRawDataType_PIR),
                 @(mk_filterByRawDataType_NanoBeacon),
                 @(mk_filterByRawDataType_Other)];
    }
    return @[@(mk_filterByRawDataType_BXPButton),
             @(mk_filterByRawDataType_BXPTag),
             @(mk_filterByRawDataType_PIR),
             @(mk_filterByRawDataType_TOF),
             @(mk_filterByRawDataType_Other)];
}

- (void)pushFilterControllerForRawType:(mk_filterByRawDataType)rawType
                         navController:(UINavigationController *)navController {
    switch (rawType) {
        case mk_filterByRawDataType_iBeacon: {
            MKFilterByBeaconController *vc = [[MKFilterByBeaconController alloc] init];
            MKAFFilterByBeaconModel *model = [[MKAFFilterByBeaconModel alloc] init];
            model.pageType = mk_filterByBeaconPageType_beacon;
            model.pageTitle = @"iBeacon Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_EddystoneUID: {
            MKFilterByUIDController *vc = [[MKFilterByUIDController alloc] init];
            MKAFFilterByUIDModel *model = [[MKAFFilterByUIDModel alloc] init];
            model.pageTitle = @"Eddystone-UID Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_EddystoneURL: {
            MKFilterByURLController *vc = [[MKFilterByURLController alloc] init];
            MKAFFilterByURLModel *model = [[MKAFFilterByURLModel alloc] init];
            model.pageTitle = @"Eddystone-URL Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_EddystoneTLM: {
            MKFilterByTLMController *vc = [[MKFilterByTLMController alloc] init];
            MKAFFilterByTLMModel *model = [[MKAFFilterByTLMModel alloc] init];
            model.pageTitle = @"Eddystone-TLM Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPBeacon: {
            MKFilterByBeaconController *vc = [[MKFilterByBeaconController alloc] init];
            MKAFFilterByBeaconModel *model = [[MKAFFilterByBeaconModel alloc] init];
            model.pageType = mk_filterByBeaconPageType_bxpBeacon;
            model.pageTitle = @"BXP-iBeacon Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPButton: {
            MKFilterByBXPButtonController *vc = [[MKFilterByBXPButtonController alloc] init];
            MKAFFilterByBXPButtonModel *model = [[MKAFFilterByBXPButtonModel alloc] init];
            model.pageTitle = @"BXP-Button Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPTag: {
            MKFilterByBXPTagController *vc = [[MKFilterByBXPTagController alloc] init];
            MKAFFilterByBXPTagModel *model = [[MKAFFilterByBXPTagModel alloc] init];
            model.pageTitle = @"BXP-T&S";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_PIR: {
            MKFilterByPirController *vc = [[MKFilterByPirController alloc] init];
            MKAFFilterByPirModel *model = [[MKAFFilterByPirModel alloc] init];
            model.pageTitle = @"MK-PIR Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_TOF: {
            MKFilterByTofController *vc = [[MKFilterByTofController alloc] init];
            MKAFFilterByTofModel *model = [[MKAFFilterByTofModel alloc] init];
            model.pageTitle = @"MK-TOF Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_NanoBeacon: {
            MKFilterByNanoController *vc = [[MKFilterByNanoController alloc] init];
            MKAFFilterByNanoBeaconModel *model = [[MKAFFilterByNanoBeaconModel alloc] init];
            model.pageTitle = @"NanoBeacon Info Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_Other: {
            MKFilterByOtherController *vc = [[MKFilterByOtherController alloc] init];
            MKAFFilterByOtherModel *model = [[MKAFFilterByOtherModel alloc] init];
            model.pageTitle = @"Other Type Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        default:
            break;
    }
}

- (void)configBXPDeviceInfoStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKAFInterface af_configFilterByBXPDeviceInfoStatus:isOn sucBlock:^{
        self.bxpDeviceInfo = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)configBXPAccStatus:(BOOL)isOn
                  sucBlock:(void (^)(void))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock {
    [MKAFInterface af_configBXPAccFilterStatus:isOn sucBlock:^{
        self.bxpAcc = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)configBXPTHStatus:(BOOL)isOn
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    [MKAFInterface af_configBXPTHFilterStatus:isOn sucBlock:^{
        self.bxpTH = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readFilterByRawDataStatus]) {
            [self operationFailedBlockWithMsg:@"Read Data Error" block:failedBlock];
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

- (BOOL)readFilterByRawDataStatus {
    __block BOOL success = NO;
    [MKAFInterface af_readFilterTypeStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.iBeacon = [returnData[@"result"][@"iBeacon"] boolValue];
        self.uid = [returnData[@"result"][@"uid"] boolValue];
        self.url = [returnData[@"result"][@"url"] boolValue];
        self.tlm = [returnData[@"result"][@"tlm"] boolValue];
        self.bxpBeacon = [returnData[@"result"][@"bxp_beacon"] boolValue];
        self.bxpDeviceInfo = [returnData[@"result"][@"bxp_deviceInfo"] boolValue];
        self.bxpAcc = [returnData[@"result"][@"bxp_acc"] boolValue];
        self.bxpTH = [returnData[@"result"][@"bxp_th"] boolValue];
        self.bxpButton = [returnData[@"result"][@"bxp_button"] boolValue];
        self.bxpTag = [returnData[@"result"][@"bxp_ts"] boolValue];
        self.pir = [returnData[@"result"][@"bxp_pir"] boolValue];
        self.tof = [returnData[@"result"][@"bxp_tof"] boolValue];
        self.nanoBeacon = [returnData[@"result"][@"nano_beacon"] boolValue];
        self.other = [returnData[@"result"][@"other"] boolValue];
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
        NSError *error = [[NSError alloc] initWithDomain:@"FilterByRawDataParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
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
        _readQueue = dispatch_queue_create("FilterByRawDataQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
