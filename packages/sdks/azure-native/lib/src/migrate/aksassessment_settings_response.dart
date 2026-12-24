// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'perf_data_settings_response.dart';

/// Data model of AKS Assessment Settings.
class const AKSAssessmentSettingsResponse({
  /// Gets or sets azure location.
  required final pulumi.Input<String> azureLocation,

  /// Gets or sets azure VM category.
  required final pulumi.Input<String> category,

  /// Gets or sets consolidation type.
  required final pulumi.Input<String> consolidation,

  /// Gets or sets currency.
  required final pulumi.Input<String> currency,

  /// Gets or sets discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets environment type.
  required final pulumi.Input<String> environmentType,

  /// Gets or sets licensing program.
  required final pulumi.Input<String> licensingProgram,

  /// Gets or sets performance data settings.
  final pulumi.Input<PerfDataSettingsResponse?>? performanceData,

  /// Gets or sets pricing tier.
  required final pulumi.Input<String> pricingTier,

  /// Gets or sets savings options.
  required final pulumi.Input<String> savingsOptions,

  /// Gets or sets scaling factor.
  final pulumi.Input<double?>? scalingFactor,

  /// Gets or sets sizing criteria.
  required final pulumi.Input<String> sizingCriteria,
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
            PerfDataSettingsResponse,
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
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      consolidation: pulumi.decodeInput(
        map['consolidation'],
        pulumi.decodeString,
      ),
      currency: pulumi.decodeInput(map['currency'], pulumi.decodeString),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      licensingProgram: pulumi.decodeInput(
        map['licensingProgram'],
        pulumi.decodeString,
      ),
      performanceData: pulumi.decodeOptionalObjectInput(
        map['performanceData'],
        PerfDataSettingsResponse.fromMap,
      ),
      pricingTier: pulumi.decodeInput(map['pricingTier'], pulumi.decodeString),
      savingsOptions: pulumi.decodeInput(
        map['savingsOptions'],
        pulumi.decodeString,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriteria: pulumi.decodeInput(
        map['sizingCriteria'],
        pulumi.decodeString,
      ),
    );
  }
}
