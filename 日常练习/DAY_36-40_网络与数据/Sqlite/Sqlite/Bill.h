//
//  Bill.h
//  Sqlite - SafeKeep 账本管理器
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Bill : NSObject

@property (nonatomic, assign) NSInteger billId;
@property (nonatomic, assign) double amount;
@property (nonatomic, copy) NSString *category;
@property (nonatomic, assign) NSInteger timestamp;
@property (nonatomic, copy) NSString *note;

- (instancetype)initWithId:(NSInteger)billId
                    amount:(double)amount
                  category:(NSString *)category
                 timestamp:(NSInteger)timestamp
                      note:(NSString *)note;

@end

NS_ASSUME_NONNULL_END
