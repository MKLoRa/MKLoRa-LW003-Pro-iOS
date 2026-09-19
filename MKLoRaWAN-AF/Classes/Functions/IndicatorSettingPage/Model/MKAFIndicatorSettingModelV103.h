//
//  MKAFIndicatorSettingModelV103.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/11/5.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAFSDKNormalDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAFIndicatorSettingModelV103 : NSObject<mk_af_indicatorSettingsProtocol>

// V1.0.3 or later
@property (nonatomic, assign)BOOL supportGps;

@property (nonatomic, assign)BOOL lowPower;

@property (nonatomic, assign)BOOL charging;

@property (nonatomic, assign)BOOL broadcast;

@property (nonatomic, assign)BOOL inFix;

@property (nonatomic, assign)BOOL fixSuccess;

@property (nonatomic, assign)BOOL fixFailed;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;


@end

NS_ASSUME_NONNULL_END
