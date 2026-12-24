// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_hybrid_inspect_statistics_response.dart';
import 'google_privacy_dlp_v2_info_type_stats_response.dart';

/// All result fields mentioned below are updated while the job is processing.
class const GooglePrivacyDlpV2ResultResponse({
  /// Statistics related to the processing of hybrid inspect.
  required final pulumi.Input<GooglePrivacyDlpV2HybridInspectStatisticsResponse>
  hybridStats,

  /// Statistics of how many instances of each info type were found during inspect job.
  required final pulumi.Input<List<GooglePrivacyDlpV2InfoTypeStatsResponse>>
  infoTypeStats,

  /// Total size in bytes that were processed.
  required final pulumi.Input<String> processedBytes,

  /// Estimate of the number of bytes to process.
  required final pulumi.Input<String> totalEstimatedBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hybridStats':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2HybridInspectStatisticsResponse,
            Map<String, dynamic>
          >(hybridStats, (value) => value.toMap()),
      'infoTypeStats':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2InfoTypeStatsResponse>,
            List<Map<String, dynamic>>
          >(
            infoTypeStats,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2InfoTypeStatsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processedBytes': processedBytes,
      'totalEstimatedBytes': totalEstimatedBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hybridStats: pulumi.decodeObjectInput(
        map['hybridStats'],
        GooglePrivacyDlpV2HybridInspectStatisticsResponse.fromMap,
      ),
      infoTypeStats: pulumi.decodeInput(
        map['infoTypeStats'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2InfoTypeStatsResponse.fromMap,
        ),
      ),
      processedBytes: pulumi.decodeInput(
        map['processedBytes'],
        pulumi.decodeString,
      ),
      totalEstimatedBytes: pulumi.decodeInput(
        map['totalEstimatedBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
