//
//  MacrosView.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "MacrosView.h"
#import "NutrientModel.h"

@interface MacrosView ()

@property (nonatomic, strong) UILabel *carbsLabel;
@property (nonatomic, strong) UIProgressView *carbsProgressView;
@property (nonatomic, strong) UILabel *proteinLabel;
@property (nonatomic, strong) UIProgressView *proteinProgressView;
@property (nonatomic, strong) UILabel *fatLabel;
@property (nonatomic, strong) UIProgressView *fatProgressView;

@property (nonatomic, strong) UILabel *carbsValueLabel;
@property (nonatomic, strong) UILabel *proteinValueLabel;
@property (nonatomic, strong) UILabel *fatValueLabel;

@end

@implementation MacrosView

- (instancetype)init {
    return [self initWithFrame:CGRectZero];
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor whiteColor];
    self.layer.cornerRadius = 12;
    self.layer.shadowColor = [UIColor blackColor].CGColor;
    self.layer.shadowOffset = CGSizeMake(0, 2);
    self.layer.shadowOpacity = 0.1;
    self.layer.shadowRadius = 4;
    
    // Carbs
    UIImageView *carbsIcon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"leaf.fill"]];
    carbsIcon.tintColor = [UIColor systemBlueColor];
    carbsIcon.frame = CGRectMake(0, 20, 27, 28);
    [self addSubview:carbsIcon];
    
    self.carbsLabel = [[UILabel alloc] init];
    self.carbsLabel.text = @"Carbs";
    self.carbsLabel.font = [UIFont systemFontOfSize:17];
    self.carbsLabel.frame = CGRectMake(31, 24, 100, 21);
    [self addSubview:self.carbsLabel];
    
    self.carbsProgressView = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleDefault];
    self.carbsProgressView.progressTintColor = [UIColor systemBlueColor];
    self.carbsProgressView.frame = CGRectMake(8, 62, 92, 4);
    [self addSubview:self.carbsProgressView];
    
    self.carbsValueLabel = [[UILabel alloc] init];
    self.carbsValueLabel.font = [UIFont systemFontOfSize:14];
    self.carbsValueLabel.textColor = [UIColor grayColor];
    self.carbsValueLabel.frame = CGRectMake(8, 70, 92, 20);
    [self addSubview:self.carbsValueLabel];
    
    // Protein
    UIImageView *proteinIcon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"fish.fill"]];
    proteinIcon.tintColor = [UIColor systemRedColor];
    proteinIcon.frame = CGRectMake(123, 20, 28, 28);
    [self addSubview:proteinIcon];
    
    self.proteinLabel = [[UILabel alloc] init];
    self.proteinLabel.text = @"Protein";
    self.proteinLabel.font = [UIFont systemFontOfSize:17];
    self.proteinLabel.frame = CGRectMake(159, 23, 100, 21);
    [self addSubview:self.proteinLabel];
    
    self.proteinProgressView = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleDefault];
    self.proteinProgressView.progressTintColor = [UIColor systemRedColor];
    self.proteinProgressView.frame = CGRectMake(139, 62, 94, 4);
    [self addSubview:self.proteinProgressView];
    
    self.proteinValueLabel = [[UILabel alloc] init];
    self.proteinValueLabel.font = [UIFont systemFontOfSize:14];
    self.proteinValueLabel.textColor = [UIColor grayColor];
    self.proteinValueLabel.frame = CGRectMake(139, 70, 94, 20);
    [self addSubview:self.proteinValueLabel];
    
    // Fat
    UIImageView *fatIcon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"drop.fill"]];
    fatIcon.tintColor = [UIColor systemYellowColor];
    fatIcon.frame = CGRectMake(265, 21, 26, 24);
    [self addSubview:fatIcon];
    
    self.fatLabel = [[UILabel alloc] init];
    self.fatLabel.text = @"Fat";
    self.fatLabel.font = [UIFont systemFontOfSize:17];
    self.fatLabel.frame = CGRectMake(299, 24, 50, 21);
    [self addSubview:self.fatLabel];
    
    self.fatProgressView = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleDefault];
    self.fatProgressView.progressTintColor = [UIColor systemYellowColor];
    self.fatProgressView.frame = CGRectMake(265, 62, 92, 4);
    [self addSubview:self.fatProgressView];
    
    self.fatValueLabel = [[UILabel alloc] init];
    self.fatValueLabel.font = [UIFont systemFontOfSize:14];
    self.fatValueLabel.textColor = [UIColor grayColor];
    self.fatValueLabel.frame = CGRectMake(265, 70, 92, 20);
    [self addSubview:self.fatValueLabel];
}

- (void)updateWithCarbs:(NutrientModel *)carbs 
                protein:(NutrientModel *)protein 
                    fat:(NutrientModel *)fat {
    if (!carbs || !protein || !fat) {
        return;
    }
    
    // 更新 Carbs
    if (self.carbsValueLabel && self.carbsProgressView) {
        self.carbsValueLabel.text = [NSString stringWithFormat:@"%.0f / %.0f g", 
                                     carbs.currentAmount, carbs.targetAmount];
        self.carbsProgressView.progress = carbs.progress;
    }
    
    // 更新 Protein
    if (self.proteinValueLabel && self.proteinProgressView) {
        self.proteinValueLabel.text = [NSString stringWithFormat:@"%.0f / %.0f g", 
                                       protein.currentAmount, protein.targetAmount];
        self.proteinProgressView.progress = protein.progress;
    }
    
    // 更新 Fat
    if (self.fatValueLabel && self.fatProgressView) {
        self.fatValueLabel.text = [NSString stringWithFormat:@"%.0f / %.0f g", 
                                   fat.currentAmount, fat.targetAmount];
        self.fatProgressView.progress = fat.progress;
    }
}

@end

