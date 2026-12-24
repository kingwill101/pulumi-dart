// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_discovery_schema_modified_cadence_response.dart';
import 'google_privacy_dlp_v2_discovery_table_modified_cadence_response.dart';

/// What must take place for a profile to be updated and how frequently it should occur. New tables are scanned as quickly as possible depending on system capacity.
class const GooglePrivacyDlpV2DiscoveryGenerationCadenceResponse({
  /// Governs when to update data profiles when a schema is modified.
  required final pulumi.Input<
    GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceResponse
  >
  schemaModifiedCadence,

  /// Governs when to update data profiles when a table is modified.
  required final pulumi.Input<
    GooglePrivacyDlpV2DiscoveryTableModifiedCadenceResponse
  >
  tableModifiedCadence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaModifiedCadence':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceResponse,
            Map<String, dynamic>
          >(schemaModifiedCadence, (value) => value.toMap()),
      'tableModifiedCadence':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DiscoveryTableModifiedCadenceResponse,
            Map<String, dynamic>
          >(tableModifiedCadence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaModifiedCadence: pulumi.decodeObjectInput(
        map['schemaModifiedCadence'],
        GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceResponse.fromMap,
      ),
      tableModifiedCadence: pulumi.decodeObjectInput(
        map['tableModifiedCadence'],
        GooglePrivacyDlpV2DiscoveryTableModifiedCadenceResponse.fromMap,
      ),
    );
  }
}
