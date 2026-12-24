// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_discovery_big_query_conditions_response.dart';
import 'google_privacy_dlp_v2_discovery_big_query_filter_response.dart';
import 'google_privacy_dlp_v2_discovery_generation_cadence_response.dart';

/// Target used to match against for discovery with BigQuery tables
class const GooglePrivacyDlpV2BigQueryDiscoveryTargetResponse({
  /// How often and when to update profiles. New tables that match both the filter and conditions are scanned as quickly as possible depending on system capacity.
  required final pulumi.Input<
    GooglePrivacyDlpV2DiscoveryGenerationCadenceResponse
  >
  cadence,

  /// In addition to matching the filter, these conditions must be true before a profile is generated.
  required final pulumi.Input<
    GooglePrivacyDlpV2DiscoveryBigQueryConditionsResponse
  >
  conditions,

  /// Tables that match this filter will not have profiles created.
  required final pulumi.Input<Map<String, dynamic>> disabled,

  /// The tables the discovery cadence applies to. The first target with a matching filter will be the one to apply to a table.
  required final pulumi.Input<GooglePrivacyDlpV2DiscoveryBigQueryFilterResponse>
  filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cadence':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DiscoveryGenerationCadenceResponse,
            Map<String, dynamic>
          >(cadence, (value) => value.toMap()),
      'conditions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DiscoveryBigQueryConditionsResponse,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'disabled': disabled,
      'filter':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DiscoveryBigQueryFilterResponse,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cadence: pulumi.decodeObjectInput(
        map['cadence'],
        GooglePrivacyDlpV2DiscoveryGenerationCadenceResponse.fromMap,
      ),
      conditions: pulumi.decodeObjectInput(
        map['conditions'],
        GooglePrivacyDlpV2DiscoveryBigQueryConditionsResponse.fromMap,
      ),
      disabled: pulumi.decodeInput(
        map['disabled'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        GooglePrivacyDlpV2DiscoveryBigQueryFilterResponse.fromMap,
      ),
    );
  }
}
