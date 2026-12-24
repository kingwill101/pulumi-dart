// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'perf_data_settings.dart';

/// Data model of AKS Assessment Settings.
class const AKSAssessmentSettings({
  /// Gets or sets azure location.
  required final pulumi.Input<String> azureLocation,

  /// Gets or sets azure VM category.
  required final pulumi.Input<dynamic> category,

  /// Gets or sets consolidation type.
  required final pulumi.Input<dynamic> consolidation,

  /// Gets or sets currency.
  required final pulumi.Input<dynamic> currency,

  /// Gets or sets discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets environment type.
  required final pulumi.Input<dynamic> environmentType,

  /// Gets or sets licensing program.
  required final pulumi.Input<dynamic> licensingProgram,

  /// Gets or sets performance data settings.
  final pulumi.Input<PerfDataSettings?>? performanceData,

  /// Gets or sets pricing tier.
  required final pulumi.Input<dynamic> pricingTier,

  /// Gets or sets savings options.
  required final pulumi.Input<dynamic> savingsOptions,

  /// Gets or sets scaling factor.
  final pulumi.Input<double?>? scalingFactor,

  /// Gets or sets sizing criteria.
  required final pulumi.Input<dynamic> sizingCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLocation': azureLocation,
      'category': category,
      'consolidation': consolidation,
      'currency': currency,
      'discountPercentage': ?discountPercentage,
      'environmentType': environmentType,
      'licensingProgram': licensingProgram,
      'performanceData':
          ?pulumi.Input.mapOptionalInputValue<
            PerfDataSettings,
            Map<String, dynamic>
          >(performanceData, (value) => value.toMap()),
      'pricingTier': pricingTier,
      'savingsOptions': savingsOptions,
      'scalingFactor': ?scalingFactor,
      'sizingCriteria': sizingCriteria,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureLocation: pulumi.decodeInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeInput(map['category'], (value) => value),
      consolidation: pulumi.decodeInput(map['consolidation'], (value) => value),
      currency: pulumi.decodeInput(map['currency'], (value) => value),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        (value) => value,
      ),
      licensingProgram: pulumi.decodeInput(
        map['licensingProgram'],
        (value) => value,
      ),
      performanceData: pulumi.decodeOptionalObjectInput(
        map['performanceData'],
        PerfDataSettings.fromMap,
      ),
      pricingTier: pulumi.decodeInput(map['pricingTier'], (value) => value),
      savingsOptions: pulumi.decodeInput(
        map['savingsOptions'],
        (value) => value,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriteria: pulumi.decodeInput(
        map['sizingCriteria'],
        (value) => value,
      ),
    );
  }
}
