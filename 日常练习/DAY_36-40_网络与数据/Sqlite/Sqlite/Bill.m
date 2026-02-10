//
//  Bill.m
//  Sqlite - SafeKeep 账本管理器
//

#import "Bill.h"

@implementation Bill

- (instancetype)initWithId:(NSInteger)billId
                    amount:(double)amount
                  category:(NSString *)category
                 timestamp:(NSInteger)timestamp
                      note:(NSString *)note {
    self = [super init];
    if (self) {
        _billId = billId;
        _amount = amount;
        _category = category ?: @"";
        _timestamp = timestamp;
        _note = note ?: @"";
    }
    return self;
}

- (NSString *)description {
    NSDate *date = [NSDate dateWithTimeIntervalSince1970:self.timestamp];
    NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
    fmt.dateFormat = @"yyyy-MM-dd HH:mm";
    return [NSString stringWithFormat:@"<Bill id=%ld amount=%.2f category=%@ time=%@ note=%@>",
            (long)self.billId, self.amount, self.category,
            [fmt stringFromDate:date], self.note];
}

@end
