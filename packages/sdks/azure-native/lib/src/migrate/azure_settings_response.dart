// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure settings for a business case.
class AzureSettingsResponse {
  /// Gets Avs labour cost percentage.
  final pulumi.Input<double?>? avsLaborCostPercentage;

  /// Migration Strategy.
  final pulumi.Input<String?>? businessCaseType;

  /// Gets comfort factor.
  final pulumi.Input<double?>? comfortFactor;

  /// Business case Currency.
  final pulumi.Input<String> currency;

  /// Gets azure Discount percentage.
  final pulumi.Input<double?>? discountPercentage;

  /// Gets IaaS labour cost percentage.
  final pulumi.Input<double?>? iaasLaborCostPercentage;

  /// Gets infrastructure growth rate.
  final pulumi.Input<double?>? infrastructureGrowthRate;

  /// Gets network cost percentage.
  final pulumi.Input<double?>? networkCostPercentage;

  /// Gets PaaS labour cost percentage.
  final pulumi.Input<double?>? paasLaborCostPercentage;

  /// Gets migration completion percentage per year.
  final pulumi.Input<Map<String, double>?>?
  perYearMigrationCompletionPercentage;

  /// Gets end time to use for performance.
  final pulumi.Input<String?>? performanceDataEndTime;

  /// Gets start time to use for performance.
  final pulumi.Input<String?>? performanceDataStartTime;

  /// Gets utilization percentile for performance.
  final pulumi.Input<double?>? performanceUtilizationPercentile;

  /// Gets the business case savings option type.
  final pulumi.Input<String?>? savingsOption;

  /// Gets or sets azure location.
  final pulumi.Input<String> targetLocation;

  /// Gets wACC percentage.
  final pulumi.Input<double?>? wacc;

  /// Workload discovery source.
  final pulumi.Input<String?>? workloadDiscoverySource;

  /// Creates a new [AzureSettingsResponse].
  /// [avsLaborCostPercentage] Gets Avs labour cost percentage.
  /// [businessCaseType] Migration Strategy.
  /// [comfortFactor] Gets comfort factor.
  /// [currency] Business case Currency.
  /// [discountPercentage] Gets azure Discount percentage.
  /// [iaasLaborCostPercentage] Gets IaaS labour cost percentage.
  /// [infrastructureGrowthRate] Gets infrastructure growth rate.
  /// [networkCostPercentage] Gets network cost percentage.
  /// [paasLaborCostPercentage] Gets PaaS labour cost percentage.
  /// [perYearMigrationCompletionPercentage] Gets migration completion percentage per year.
  /// [performanceDataEndTime] Gets end time to use for performance.
  /// [performanceDataStartTime] Gets start time to use for performance.
  /// [performanceUtilizationPercentile] Gets utilization percentile for performance.
  /// [savingsOption] Gets the business case savings option type.
  /// [targetLocation] Gets or sets azure location.
  /// [wacc] Gets wACC percentage.
  /// [workloadDiscoverySource] Workload discovery source.
  new({
    pulumi.Input<double?>? avsLaborCostPercentage,
    pulumi.Input<String?>? businessCaseType,
    pulumi.Input<double?>? comfortFactor,
    pulumi.Input<String>? currency,
    this.discountPercentage,
    pulumi.Input<double?>? iaasLaborCostPercentage,
    pulumi.Input<double?>? infrastructureGrowthRate,
    pulumi.Input<double?>? networkCostPercentage,
    pulumi.Input<double?>? paasLaborCostPercentage,
    this.perYearMigrationCompletionPercentage,
    this.performanceDataEndTime,
    this.performanceDataStartTime,
    pulumi.Input<double?>? performanceUtilizationPercentile,
    pulumi.Input<String?>? savingsOption,
    required this.targetLocation,
    this.wacc,
    pulumi.Input<String?>? workloadDiscoverySource,
  }) : avsLaborCostPercentage =
           avsLaborCostPercentage ?? pulumi.Input.fromValue(75),
       businessCaseType =
           businessCaseType ?? pulumi.Input.fromValue('OptimizeForCost'),
       comfortFactor = comfortFactor ?? pulumi.Input.fromValue(1),
       currency = currency ?? pulumi.Input.fromValue('USD'),
       iaasLaborCostPercentage =
           iaasLaborCostPercentage ?? pulumi.Input.fromValue(75),
       infrastructureGrowthRate =
           infrastructureGrowthRate ?? pulumi.Input.fromValue(5),
       networkCostPercentage =
           networkCostPercentage ?? pulumi.Input.fromValue(5),
       paasLaborCostPercentage =
           paasLaborCostPercentage ?? pulumi.Input.fromValue(60),
       performanceUtilizationPercentile =
           performanceUtilizationPercentile ?? pulumi.Input.fromValue(95),
       savingsOption = savingsOption ?? pulumi.Input.fromValue('RI3Year'),
       workloadDiscoverySource =
           workloadDiscoverySource ?? pulumi.Input.fromValue('Appliance');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avsLaborCostPercentage': ?avsLaborCostPercentage,
      'businessCaseType': ?businessCaseType,
      'comfortFactor': ?comfortFactor,
      'currency': currency,
      'discountPercentage': ?discountPercentage,
      'iaasLaborCostPercentage': ?iaasLaborCostPercentage,
      'infrastructureGrowthRate': ?infrastructureGrowthRate,
      'networkCostPercentage': ?networkCostPercentage,
      'paasLaborCostPercentage': ?paasLaborCostPercentage,
      'perYearMigrationCompletionPercentage':
          ?perYearMigrationCompletionPercentage,
      'performanceDataEndTime': ?performanceDataEndTime,
      'performanceDataStartTime': ?performanceDataStartTime,
      'performanceUtilizationPercentile': ?performanceUtilizationPercentile,
      'savingsOption': ?savingsOption,
      'targetLocation': targetLocation,
      'wacc': ?wacc,
      'workloadDiscoverySource': ?workloadDiscoverySource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avsLaborCostPercentage: pulumi.decodeOptionalInput(
        map['avsLaborCostPercentage'],
        pulumi.decodeNumber,
      ),
      businessCaseType: pulumi.decodeOptionalInput(
        map['businessCaseType'],
        pulumi.decodeString,
      ),
      comfortFactor: pulumi.decodeOptionalInput(
        map['comfortFactor'],
        pulumi.decodeNumber,
      ),
      currency: pulumi.decodeInput(map['currency'], pulumi.decodeString),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      iaasLaborCostPercentage: pulumi.decodeOptionalInput(
        map['iaasLaborCostPercentage'],
        pulumi.decodeNumber,
      ),
      infrastructureGrowthRate: pulumi.decodeOptionalInput(
        map['infrastructureGrowthRate'],
        pulumi.decodeNumber,
      ),
      networkCostPercentage: pulumi.decodeOptionalInput(
        map['networkCostPercentage'],
        pulumi.decodeNumber,
      ),
      paasLaborCostPercentage: pulumi.decodeOptionalInput(
        map['paasLaborCostPercentage'],
        pulumi.decodeNumber,
      ),
      perYearMigrationCompletionPercentage: pulumi.decodeOptionalInput(
        map['perYearMigrationCompletionPercentage'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      performanceDataEndTime: pulumi.decodeOptionalInput(
        map['performanceDataEndTime'],
        pulumi.decodeString,
      ),
      performanceDataStartTime: pulumi.decodeOptionalInput(
        map['performanceDataStartTime'],
        pulumi.decodeString,
      ),
      performanceUtilizationPercentile: pulumi.decodeOptionalInput(
        map['performanceUtilizationPercentile'],
        pulumi.decodeNumber,
      ),
      savingsOption: pulumi.decodeOptionalInput(
        map['savingsOption'],
        pulumi.decodeString,
      ),
      targetLocation: pulumi.decodeInput(
        map['targetLocation'],
        pulumi.decodeString,
      ),
      wacc: pulumi.decodeOptionalInput(map['wacc'], pulumi.decodeNumber),
      workloadDiscoverySource: pulumi.decodeOptionalInput(
        map['workloadDiscoverySource'],
        pulumi.decodeString,
      ),
    );
  }
}
