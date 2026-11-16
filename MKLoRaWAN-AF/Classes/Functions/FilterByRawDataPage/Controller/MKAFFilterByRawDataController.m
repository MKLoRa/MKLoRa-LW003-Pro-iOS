//
//  MKAFFilterByRawDataController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAFFilterByRawDataController.h"
#import "MKFilterByRawDataController.h"
#import "MKAFFilterByRawDataModel.h"

@implementation MKAFFilterByRawDataController

- (instancetype)init {
    MKAFFilterByRawDataModel *model = [[MKAFFilterByRawDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
