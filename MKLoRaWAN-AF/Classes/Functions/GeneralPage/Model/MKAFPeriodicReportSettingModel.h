//
//  MKAFPeriodicReportSettingModel.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKLoRaPeriodicReportSettingPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAFPeriodicReportSettingModel : NSObject <MKLoRaPeriodicReportSettingPageProtocol>

@property (nonatomic, copy)NSString *interval;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
