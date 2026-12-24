// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_categorical_stats_config.dart';
import 'google_privacy_dlp_v2_delta_presence_estimation_config.dart';
import 'google_privacy_dlp_v2_kanonymity_config.dart';
import 'google_privacy_dlp_v2_kmap_estimation_config.dart';
import 'google_privacy_dlp_v2_ldiversity_config.dart';
import 'google_privacy_dlp_v2_numerical_stats_config.dart';

/// Privacy metric to compute for reidentification risk analysis.
class const GooglePrivacyDlpV2PrivacyMetric({
  /// Categorical stats
  final pulumi.Input<GooglePrivacyDlpV2CategoricalStatsConfig?>?
  categoricalStatsConfig,

  /// delta-presence
  final pulumi.Input<GooglePrivacyDlpV2DeltaPresenceEstimationConfig?>?
  deltaPresenceEstimationConfig,

  /// K-anonymity
  final pulumi.Input<GooglePrivacyDlpV2KAnonymityConfig?>? kAnonymityConfig,

  /// k-map
  final pulumi.Input<GooglePrivacyDlpV2KMapEstimationConfig?>?
  kMapEstimationConfig,

  /// l-diversity
  final pulumi.Input<GooglePrivacyDlpV2LDiversityConfig?>? lDiversityConfig,

  /// Numerical stats
  final pulumi.Input<GooglePrivacyDlpV2NumericalStatsConfig?>?
  numericalStatsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalStatsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2CategoricalStatsConfig,
            Map<String, dynamic>
          >(categoricalStatsConfig, (value) => value.toMap()),
      'deltaPresenceEstimationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DeltaPresenceEstimationConfig,
            Map<String, dynamic>
          >(deltaPresenceEstimationConfig, (value) => value.toMap()),
      'kAnonymityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2KAnonymityConfig,
            Map<String, dynamic>
          >(kAnonymityConfig, (value) => value.toMap()),
      'kMapEstimationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2KMapEstimationConfig,
            Map<String, dynamic>
          >(kMapEstimationConfig, (value) => value.toMap()),
      'lDiversityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2LDiversityConfig,
            Map<String, dynamic>
          >(lDiversityConfig, (value) => value.toMap()),
      'numericalStatsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2NumericalStatsConfig,
            Map<String, dynamic>
          >(numericalStatsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalStatsConfig: pulumi.decodeOptionalObjectInput(
        map['categoricalStatsConfig'],
        GooglePrivacyDlpV2CategoricalStatsConfig.fromMap,
      ),
      deltaPresenceEstimationConfig: pulumi.decodeOptionalObjectInput(
        map['deltaPresenceEstimationConfig'],
        GooglePrivacyDlpV2DeltaPresenceEstimationConfig.fromMap,
      ),
      kAnonymityConfig: pulumi.decodeOptionalObjectInput(
        map['kAnonymityConfig'],
        GooglePrivacyDlpV2KAnonymityConfig.fromMap,
      ),
      kMapEstimationConfig: pulumi.decodeOptionalObjectInput(
        map['kMapEstimationConfig'],
        GooglePrivacyDlpV2KMapEstimationConfig.fromMap,
      ),
      lDiversityConfig: pulumi.decodeOptionalObjectInput(
        map['lDiversityConfig'],
        GooglePrivacyDlpV2LDiversityConfig.fromMap,
      ),
      numericalStatsConfig: pulumi.decodeOptionalObjectInput(
        map['numericalStatsConfig'],
        GooglePrivacyDlpV2NumericalStatsConfig.fromMap,
      ),
    );
  }
}
