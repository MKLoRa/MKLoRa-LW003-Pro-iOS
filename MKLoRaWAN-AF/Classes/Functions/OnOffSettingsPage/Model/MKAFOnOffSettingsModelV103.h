//
//  MKAFOnOffSettingsModelV103.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/11/4.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAFOnOffSettingsModelV103 : NSObject

@property (nonatomic, assign)BOOL offByButton;

@property (nonatomic, assign)BOOL shutDown;

@property (nonatomic, assign)BOOL autoPowerOn;

/// 0: DC Cable 1:External Solar Panel with DC Connector
@property (nonatomic, assign)NSInteger powerType;

/// 0: DC Priority 1: Self-Powered Solar Priority(LW003-B PRO-C)
@property (nonatomic, assign)NSInteger chargePriority;

/// 0: 5% 1: 10% 2: 20% 3: 30%(LW003-B PRO-C)
@property (nonatomic, assign)NSInteger minBatteryLevel;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
