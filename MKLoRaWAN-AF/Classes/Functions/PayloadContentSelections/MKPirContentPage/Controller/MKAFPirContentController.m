//
//  MKAFPirContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2025/5/16.
//  Copyright © 2025 lovexiaoxia. All rights reserved.
//

#import "MKAFPirContentController.h"

#import "MKAFPirContentModel.h"

@implementation MKAFPirContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFPirContentModel alloc] init];
    }
    return self;
}

@end
