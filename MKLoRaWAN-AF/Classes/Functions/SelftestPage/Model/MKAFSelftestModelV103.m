//
//  MKAFSelftestModelV103.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/5/26.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFSelftestModelV103.h"

#import "MKMacroDefines.h"

#import "MKAFInterface+MKAFConfig.h"
#import "MKAFInterface.h"

@interface MKAFSelftestModelV103 ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKAFSelftestModelV103

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readPCBAStatus]) {
            [self operationFailedBlockWithMsg:@"Read PCBA Status Error" block:failedBlock];
            return;
        }
        if (![self readSelftestStatus]) {
            [self operationFailedBlockWithMsg:@"Read Self Test Status Error" block:failedBlock];
            return;
        }
        if (![self readLowPowerLoRaVoltageThreshold]) {
            [self operationFailedBlockWithMsg:@"Read LoRa Voltage Threshold Error" block:failedBlock];
            return;
        }
        if (![self readLowPowerLoRaMinSampleInterval]) {
            [self operationFailedBlockWithMsg:@"Read LoRa Sample Interval Error" block:failedBlock];
            return;
        }
        if (![self readLowPowerLoRaSampleTimes]) {
            [self operationFailedBlockWithMsg:@"Read LoRa Sample Times Error" block:failedBlock];
            return;
        }
        if (![self readLowPowerGPSVoltageThreshold]) {
            [self operationFailedBlockWithMsg:@"Read GPS Voltage Threshold Error" block:failedBlock];
            return;
        }
        if (![self readLowPowerGPSMinSampleInterval]) {
            [self operationFailedBlockWithMsg:@"Read GPS Sample Interval Error" block:failedBlock];
            return;
        }
        if (![self readLowPowerGPSSampleTimes]) {
            [self operationFailedBlockWithMsg:@"Read GPS Sample Times Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            sucBlock();
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        
        if (![self configLowPowerLoRaVoltageThreshold]) {
            [self operationFailedBlockWithMsg:@"Config LoRa Voltage Threshold Error" block:failedBlock];
            return;
        }
        if (![self configLowPowerLoRaMinSampleInterval]) {
            [self operationFailedBlockWithMsg:@"Config LoRa Sample Interval Error" block:failedBlock];
            return;
        }
        if (![self configLowPowerLoRaSampleTimes]) {
            [self operationFailedBlockWithMsg:@"Config LoRa Sample Times Error" block:failedBlock];
            return;
        }
        
        if (![self configLowPowerGPSVoltageThreshold]) {
            [self operationFailedBlockWithMsg:@"Config GPS Voltage Threshold Error" block:failedBlock];
            return;
        }
        if (![self configLowPowerGPSMinSampleInterval]) {
            [self operationFailedBlockWithMsg:@"Config GPS Sample Interval Error" block:failedBlock];
            return;
        }
        if (![self configLowPowerGPSSampleTimes]) {
            [self operationFailedBlockWithMsg:@"Config GPS Sample Times Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (BOOL)validParams {
    if (self.voltageThreshold1 < 0 || self.voltageThreshold1 > 20) {
        return NO;
    }
    if (!ValidStr(self.sampleInterval1) || [self.sampleInterval1 integerValue] < 1 || [self.sampleInterval1 integerValue] > 1440) {
        return NO;
    }
    if (!ValidStr(self.sampleTimes1) || [self.sampleTimes1 integerValue] < 1 || [self.sampleTimes1 integerValue] > 100) {
        return NO;
    }
    
    if (self.voltageThreshold2 < 0 || self.voltageThreshold2 > 20) {
        return NO;
    }
    if (!ValidStr(self.sampleInterval2) || [self.sampleInterval2 integerValue] < 1 || [self.sampleInterval2 integerValue] > 1440) {
        return NO;
    }
    if (!ValidStr(self.sampleTimes2) || [self.sampleTimes2 integerValue] < 1 || [self.sampleTimes2 integerValue] > 100) {
        return NO;
    }
    
    return YES;
}

#pragma mark - interface
- (BOOL)readPCBAStatus {
    __block BOOL success = NO;
    [MKAFInterface af_readPCBAStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.pcbaStatus = returnData[@"result"][@"status"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readSelftestStatus {
    __block BOOL success = NO;
    [MKAFInterface af_readSelftestStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSString *binary = [self binaryByhex:returnData[@"result"][@"status"]];
        self.flash = [binary substringWithRange:NSMakeRange(7, 1)];
        self.thData = [binary substringWithRange:NSMakeRange(6, 1)];
        self.axis = [binary substringWithRange:NSMakeRange(5, 1)];
        self.gps = [binary substringWithRange:NSMakeRange(4, 1)];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLowPowerLoRaVoltageThreshold {
    __block BOOL success = NO;
    [MKAFInterface af_readLowPowerLoRaVoltageThresholdWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.voltageThreshold1 = [returnData[@"result"][@"threshold"] integerValue] - 44;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLowPowerLoRaVoltageThreshold {
    __block BOOL success = NO;
    [MKAFInterface af_configLowPowerLoRaVoltageThreshold:(self.voltageThreshold1 + 44) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLowPowerLoRaMinSampleInterval {
    __block BOOL success = NO;
    [MKAFInterface af_readLowPowerLoRaMinSampleIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.sampleInterval1 = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLowPowerLoRaMinSampleInterval {
    __block BOOL success = NO;
    [MKAFInterface af_configLowPowerLoRaMinSampleInterval:[self.sampleInterval1 integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLowPowerLoRaSampleTimes {
    __block BOOL success = NO;
    [MKAFInterface af_readLowPowerLoRaSampleTimesWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.sampleTimes1 = returnData[@"result"][@"times"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLowPowerLoRaSampleTimes {
    __block BOOL success = NO;
    [MKAFInterface af_configLowPowerLoRaSampleTimes:[self.sampleTimes1 integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLowPowerGPSVoltageThreshold {
    __block BOOL success = NO;
    [MKAFInterface af_readLowPowerGPSVoltageThresholdWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.voltageThreshold2 = [returnData[@"result"][@"threshold"] integerValue] - 44;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLowPowerGPSVoltageThreshold {
    __block BOOL success = NO;
    [MKAFInterface af_configLowPowerGPSVoltageThreshold:(self.voltageThreshold2 + 44) sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLowPowerGPSMinSampleInterval {
    __block BOOL success = NO;
    [MKAFInterface af_readLowPowerGPSMinSampleIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.sampleInterval2 = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLowPowerGPSMinSampleInterval {
    __block BOOL success = NO;
    [MKAFInterface af_configLowPowerGPSMinSampleInterval:[self.sampleInterval2 integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLowPowerGPSSampleTimes {
    __block BOOL success = NO;
    [MKAFInterface af_readLowPowerGPSSampleTimesWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.sampleTimes2 = returnData[@"result"][@"times"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLowPowerGPSSampleTimes {
    __block BOOL success = NO;
    [MKAFInterface af_configLowPowerGPSSampleTimes:[self.sampleTimes2 integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (NSString *)binaryByhex:(NSString *)hex {
    NSDictionary *hexDic = @{
                             @"0":@"0000",@"1":@"0001",@"2":@"0010",
                             @"3":@"0011",@"4":@"0100",@"5":@"0101",
                             @"6":@"0110",@"7":@"0111",@"8":@"1000",
                             @"9":@"1001",@"A":@"1010",@"a":@"1010",
                             @"B":@"1011",@"b":@"1011",@"C":@"1100",
                             @"c":@"1100",@"D":@"1101",@"d":@"1101",
                             @"E":@"1110",@"e":@"1110",@"F":@"1111",
                             @"f":@"1111",
                             };
    NSString *binaryString = @"";
    for (int i=0; i<[hex length]; i++) {
        NSRange rage;
        rage.length = 1;
        rage.location = i;
        NSString *key = [hex substringWithRange:rage];
        binaryString = [NSString stringWithFormat:@"%@%@",binaryString,
                        [NSString stringWithFormat:@"%@",[hexDic objectForKey:key]]];
        
    }
    
    return binaryString;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"selftest"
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
        _readQueue = dispatch_queue_create("selftestQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
