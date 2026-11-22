//
//  MKAFTLMContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/28.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFTLMContentController.h"

#import "MKAFTLMContentModel.h"

@implementation MKAFTLMContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFTLMContentModel alloc] init];
    }
    return self;
}

@end
