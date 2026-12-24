// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_categorical_stats_config_response.dart';
import 'google_privacy_dlp_v2_delta_presence_estimation_config_response.dart';
import 'google_privacy_dlp_v2_kanonymity_config_response.dart';
import 'google_privacy_dlp_v2_kmap_estimation_config_response.dart';
import 'google_privacy_dlp_v2_ldiversity_config_response.dart';
import 'google_privacy_dlp_v2_numerical_stats_config_response.dart';

/// Privacy metric to compute for reidentification risk analysis.
class const GooglePrivacyDlpV2PrivacyMetricResponse({
  /// Categorical stats
  required final pulumi.Input<GooglePrivacyDlpV2CategoricalStatsConfigResponse>
  categoricalStatsConfig,

  /// delta-presence
  required final pulumi.Input<
    GooglePrivacyDlpV2DeltaPresenceEstimationConfigResponse
  >
  deltaPresenceEstimationConfig,

  /// K-anonymity
  required final pulumi.Input<GooglePrivacyDlpV2KAnonymityConfigResponse>
  kAnonymityConfig,

  /// k-map
  required final pulumi.Input<GooglePrivacyDlpV2KMapEstimationConfigResponse>
  kMapEstimationConfig,

  /// l-diversity
  required final pulumi.Input<GooglePrivacyDlpV2LDiversityConfigResponse>
  lDiversityConfig,

  /// Numerical stats
  required final pulumi.Input<GooglePrivacyDlpV2NumericalStatsConfigResponse>
  numericalStatsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalStatsConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CategoricalStatsConfigResponse,
            Map<String, dynamic>
          >(categoricalStatsConfig, (value) => value.toMap()),
      'deltaPresenceEstimationConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DeltaPresenceEstimationConfigResponse,
            Map<String, dynamic>
          >(deltaPresenceEstimationConfig, (value) => value.toMap()),
      'kAnonymityConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2KAnonymityConfigResponse,
            Map<String, dynamic>
          >(kAnonymityConfig, (value) => value.toMap()),
      'kMapEstimationConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2KMapEstimationConfigResponse,
            Map<String, dynamic>
          >(kMapEstimationConfig, (value) => value.toMap()),
      'lDiversityConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2LDiversityConfigResponse,
            Map<String, dynamic>
          >(lDiversityConfig, (value) => value.toMap()),
      'numericalStatsConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2NumericalStatsConfigResponse,
            Map<String, dynamic>
          >(numericalStatsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalStatsConfig: pulumi.decodeObjectInput(
        map['categoricalStatsConfig'],
        GooglePrivacyDlpV2CategoricalStatsConfigResponse.fromMap,
      ),
      deltaPresenceEstimationConfig: pulumi.decodeObjectInput(
        map['deltaPresenceEstimationConfig'],
        GooglePrivacyDlpV2DeltaPresenceEstimationConfigResponse.fromMap,
      ),
      kAnonymityConfig: pulumi.decodeObjectInput(
        map['kAnonymityConfig'],
        GooglePrivacyDlpV2KAnonymityConfigResponse.fromMap,
      ),
      kMapEstimationConfig: pulumi.decodeObjectInput(
        map['kMapEstimationConfig'],
        GooglePrivacyDlpV2KMapEstimationConfigResponse.fromMap,
      ),
      lDiversityConfig: pulumi.decodeObjectInput(
        map['lDiversityConfig'],
        GooglePrivacyDlpV2LDiversityConfigResponse.fromMap,
      ),
      numericalStatsConfig: pulumi.decodeObjectInput(
        map['numericalStatsConfig'],
        GooglePrivacyDlpV2NumericalStatsConfigResponse.fromMap,
      ),
    );
  }
}
