//
//  MKAFMotionReportSettingModel.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/3/18.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKLoRaMotionModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAFMotionReportSettingModel : NSObject <MKLoRaMotionModePageProtocol>

@property (nonatomic, assign)BOOL fixOnStart;

@property (nonatomic, copy)NSString *numberOfFixOnStart;


@property (nonatomic, assign)BOOL fixInTrip;

@property (nonatomic, copy)NSString *reportIntervalInTrip;


@property (nonatomic, assign)BOOL fixOnEnd;

@property (nonatomic, copy)NSString *tripEndTimeout;

@property (nonatomic, copy)NSString *numberOfFixOnEnd;

@property (nonatomic, copy)NSString *reportIntervalOnEnd;


@property (nonatomic, assign)BOOL fixOnStationary;

@property (nonatomic, copy)NSString *reportIntervalOnStationary;


@property (nonatomic, assign)BOOL notifyEventOnStart;

@property (nonatomic, assign)BOOL notifyEventInTrip;

@property (nonatomic, assign)BOOL notifyEventOnEnd;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
