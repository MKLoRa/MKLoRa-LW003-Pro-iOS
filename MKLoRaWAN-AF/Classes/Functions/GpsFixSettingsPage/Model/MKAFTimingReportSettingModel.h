//
//  MKAFTimingReportSettingModel.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAFSDKNormalDefines.h"
#import "MKLoRaTimingReportSettingPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAFTimingReportSettingTimePointModel : NSObject<mk_af_timingModeReportingTimePointProtocol>

/// 0~23
@property (nonatomic, assign)NSInteger hour;

/// 0 ~ 59
@property (nonatomic, assign)NSInteger minuteGear;

@end

@interface MKAFTimingReportSettingModel : NSObject <MKLoRaTimingReportSettingPageProtocol>

@property (nonatomic, strong)NSArray <MKAFTimingReportSettingTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKAFTimingReportSettingTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
