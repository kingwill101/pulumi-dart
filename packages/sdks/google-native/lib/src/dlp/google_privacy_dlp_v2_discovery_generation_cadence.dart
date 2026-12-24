// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_discovery_schema_modified_cadence.dart';
import 'google_privacy_dlp_v2_discovery_table_modified_cadence.dart';

/// What must take place for a profile to be updated and how frequently it should occur. New tables are scanned as quickly as possible depending on system capacity.
class const GooglePrivacyDlpV2DiscoveryGenerationCadence({
  /// Governs when to update data profiles when a schema is modified.
  final pulumi.Input<GooglePrivacyDlpV2DiscoverySchemaModifiedCadence?>?
  schemaModifiedCadence,

  /// Governs when to update data profiles when a table is modified.
  final pulumi.Input<GooglePrivacyDlpV2DiscoveryTableModifiedCadence?>?
  tableModifiedCadence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaModifiedCadence':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DiscoverySchemaModifiedCadence,
            Map<String, dynamic>
          >(schemaModifiedCadence, (value) => value.toMap()),
      'tableModifiedCadence':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DiscoveryTableModifiedCadence,
            Map<String, dynamic>
          >(tableModifiedCadence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaModifiedCadence: pulumi.decodeOptionalObjectInput(
        map['schemaModifiedCadence'],
        GooglePrivacyDlpV2DiscoverySchemaModifiedCadence.fromMap,
      ),
      tableModifiedCadence: pulumi.decodeOptionalObjectInput(
        map['tableModifiedCadence'],
        GooglePrivacyDlpV2DiscoveryTableModifiedCadence.fromMap,
      ),
    );
  }
}
