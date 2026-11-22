//
//  MKAFTofContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2025/5/16.
//  Copyright © 2025 lovexiaoxia. All rights reserved.
//

#import "MKAFTofContentController.h"

#import "MKAFTofContentModel.h"

@implementation MKAFTofContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFTofContentModel alloc] init];
    }
    return self;
}

@end
