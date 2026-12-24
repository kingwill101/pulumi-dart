// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_discovery_big_query_conditions.dart';
import 'google_privacy_dlp_v2_discovery_big_query_filter.dart';
import 'google_privacy_dlp_v2_discovery_generation_cadence.dart';

/// Target used to match against for discovery with BigQuery tables
class const GooglePrivacyDlpV2BigQueryDiscoveryTarget({
  /// How often and when to update profiles. New tables that match both the filter and conditions are scanned as quickly as possible depending on system capacity.
  final pulumi.Input<GooglePrivacyDlpV2DiscoveryGenerationCadence?>? cadence,

  /// In addition to matching the filter, these conditions must be true before a profile is generated.
  final pulumi.Input<GooglePrivacyDlpV2DiscoveryBigQueryConditions?>?
  conditions,

  /// Tables that match this filter will not have profiles created.
  final pulumi.Input<Map<String, dynamic>?>? disabled,

  /// The tables the discovery cadence applies to. The first target with a matching filter will be the one to apply to a table.
  required final pulumi.Input<GooglePrivacyDlpV2DiscoveryBigQueryFilter> filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cadence':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DiscoveryGenerationCadence,
            Map<String, dynamic>
          >(cadence, (value) => value.toMap()),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DiscoveryBigQueryConditions,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'disabled': ?disabled,
      'filter':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DiscoveryBigQueryFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cadence: pulumi.decodeOptionalObjectInput(
        map['cadence'],
        GooglePrivacyDlpV2DiscoveryGenerationCadence.fromMap,
      ),
      conditions: pulumi.decodeOptionalObjectInput(
        map['conditions'],
        GooglePrivacyDlpV2DiscoveryBigQueryConditions.fromMap,
      ),
      disabled: pulumi.decodeOptionalInput(
        map['disabled'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        GooglePrivacyDlpV2DiscoveryBigQueryFilter.fromMap,
      ),
    );
  }
}
