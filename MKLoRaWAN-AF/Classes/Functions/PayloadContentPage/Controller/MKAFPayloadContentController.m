//
//  MKAFPayloadContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/26.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFPayloadContentController.h"

#import "MKAFPayloadContentModel.h"

@implementation MKAFPayloadContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFPayloadContentModel alloc] init];
    }
    return self;
}

@end
