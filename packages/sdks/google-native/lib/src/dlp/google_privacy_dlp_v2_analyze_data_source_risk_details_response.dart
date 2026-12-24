// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_table_response.dart';
import 'google_privacy_dlp_v2_categorical_stats_result_response.dart';
import 'google_privacy_dlp_v2_delta_presence_estimation_result_response.dart';
import 'google_privacy_dlp_v2_kanonymity_result_response.dart';
import 'google_privacy_dlp_v2_kmap_estimation_result_response.dart';
import 'google_privacy_dlp_v2_ldiversity_result_response.dart';
import 'google_privacy_dlp_v2_numerical_stats_result_response.dart';
import 'google_privacy_dlp_v2_privacy_metric_response.dart';
import 'google_privacy_dlp_v2_requested_risk_analysis_options_response.dart';

/// Result of a risk analysis operation request.
class const GooglePrivacyDlpV2AnalyzeDataSourceRiskDetailsResponse({
  /// Categorical stats result
  required final pulumi.Input<GooglePrivacyDlpV2CategoricalStatsResultResponse>
  categoricalStatsResult,

  /// Delta-presence result
  required final pulumi.Input<
    GooglePrivacyDlpV2DeltaPresenceEstimationResultResponse
  >
  deltaPresenceEstimationResult,

  /// K-anonymity result
  required final pulumi.Input<GooglePrivacyDlpV2KAnonymityResultResponse>
  kAnonymityResult,

  /// K-map result
  required final pulumi.Input<GooglePrivacyDlpV2KMapEstimationResultResponse>
  kMapEstimationResult,

  /// L-divesity result
  required final pulumi.Input<GooglePrivacyDlpV2LDiversityResultResponse>
  lDiversityResult,

  /// Numerical stats result
  required final pulumi.Input<GooglePrivacyDlpV2NumericalStatsResultResponse>
  numericalStatsResult,

  /// The configuration used for this job.
  required final pulumi.Input<
    GooglePrivacyDlpV2RequestedRiskAnalysisOptionsResponse
  >
  requestedOptions,

  /// Privacy metric to compute.
  required final pulumi.Input<GooglePrivacyDlpV2PrivacyMetricResponse>
  requestedPrivacyMetric,

  /// Input dataset to compute metrics over.
  required final pulumi.Input<GooglePrivacyDlpV2BigQueryTableResponse>
  requestedSourceTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricalStatsResult':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CategoricalStatsResultResponse,
            Map<String, dynamic>
          >(categoricalStatsResult, (value) => value.toMap()),
      'deltaPresenceEstimationResult':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DeltaPresenceEstimationResultResponse,
            Map<String, dynamic>
          >(deltaPresenceEstimationResult, (value) => value.toMap()),
      'kAnonymityResult':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2KAnonymityResultResponse,
            Map<String, dynamic>
          >(kAnonymityResult, (value) => value.toMap()),
      'kMapEstimationResult':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2KMapEstimationResultResponse,
            Map<String, dynamic>
          >(kMapEstimationResult, (value) => value.toMap()),
      'lDiversityResult':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2LDiversityResultResponse,
            Map<String, dynamic>
          >(lDiversityResult, (value) => value.toMap()),
      'numericalStatsResult':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2NumericalStatsResultResponse,
            Map<String, dynamic>
          >(numericalStatsResult, (value) => value.toMap()),
      'requestedOptions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RequestedRiskAnalysisOptionsResponse,
            Map<String, dynamic>
          >(requestedOptions, (value) => value.toMap()),
      'requestedPrivacyMetric':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2PrivacyMetricResponse,
            Map<String, dynamic>
          >(requestedPrivacyMetric, (value) => value.toMap()),
      'requestedSourceTable':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2BigQueryTableResponse,
            Map<String, dynamic>
          >(requestedSourceTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricalStatsResult: pulumi.decodeObjectInput(
        map['categoricalStatsResult'],
        GooglePrivacyDlpV2CategoricalStatsResultResponse.fromMap,
      ),
      deltaPresenceEstimationResult: pulumi.decodeObjectInput(
        map['deltaPresenceEstimationResult'],
        GooglePrivacyDlpV2DeltaPresenceEstimationResultResponse.fromMap,
      ),
      kAnonymityResult: pulumi.decodeObjectInput(
        map['kAnonymityResult'],
        GooglePrivacyDlpV2KAnonymityResultResponse.fromMap,
      ),
      kMapEstimationResult: pulumi.decodeObjectInput(
        map['kMapEstimationResult'],
        GooglePrivacyDlpV2KMapEstimationResultResponse.fromMap,
      ),
      lDiversityResult: pulumi.decodeObjectInput(
        map['lDiversityResult'],
        GooglePrivacyDlpV2LDiversityResultResponse.fromMap,
      ),
      numericalStatsResult: pulumi.decodeObjectInput(
        map['numericalStatsResult'],
        GooglePrivacyDlpV2NumericalStatsResultResponse.fromMap,
      ),
      requestedOptions: pulumi.decodeObjectInput(
        map['requestedOptions'],
        GooglePrivacyDlpV2RequestedRiskAnalysisOptionsResponse.fromMap,
      ),
      requestedPrivacyMetric: pulumi.decodeObjectInput(
        map['requestedPrivacyMetric'],
        GooglePrivacyDlpV2PrivacyMetricResponse.fromMap,
      ),
      requestedSourceTable: pulumi.decodeObjectInput(
        map['requestedSourceTable'],
        GooglePrivacyDlpV2BigQueryTableResponse.fromMap,
      ),
    );
  }
}
