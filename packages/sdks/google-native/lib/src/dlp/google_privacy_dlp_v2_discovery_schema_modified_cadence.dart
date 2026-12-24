// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_discovery_schema_modified_cadence_frequency.dart';
import 'google_privacy_dlp_v2_discovery_schema_modified_cadence_types_item.dart';

/// The cadence at which to update data profiles when a schema is modified.
class const GooglePrivacyDlpV2DiscoverySchemaModifiedCadence({
  /// How frequently profiles may be updated when schemas are modified. Defaults to monthly.
  final pulumi.Input<
    GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceFrequency?
  >?
  frequency,

  /// The type of events to consider when deciding if the table's schema has been modified and should have the profile updated. Defaults to NEW_COLUMNS.
  final pulumi.Input<
    List<GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceTypesItem>?
  >?
  types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceFrequency,
            String
          >(frequency, (value) => value.wireValue),
      'types':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceTypesItem>,
            List<String>
          >(
            types,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceTypesItem,
                  String
                >(value, (value) => value.wireValue),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeEnumOptionalInput(
        map['frequency'],
        GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceFrequency.fromValue,
      ),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeEnumList(
          value,
          GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceTypesItem.fromValue,
        ),
      ),
    );
  }
}
