// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_discovery_table_modified_cadence_frequency.dart';
import 'google_privacy_dlp_v2_discovery_table_modified_cadence_types_item.dart';

/// The cadence at which to update data profiles when a table is modified.
class const GooglePrivacyDlpV2DiscoveryTableModifiedCadence({
  /// How frequently data profiles can be updated when tables are modified. Defaults to never.
  final pulumi.Input<GooglePrivacyDlpV2DiscoveryTableModifiedCadenceFrequency?>?
  frequency,

  /// The type of events to consider when deciding if the table has been modified and should have the profile updated. Defaults to MODIFIED_TIMESTAMP.
  final pulumi.Input<
    List<GooglePrivacyDlpV2DiscoveryTableModifiedCadenceTypesItem>?
  >?
  types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DiscoveryTableModifiedCadenceFrequency,
            String
          >(frequency, (value) => value.wireValue),
      'types':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2DiscoveryTableModifiedCadenceTypesItem>,
            List<String>
          >(
            types,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2DiscoveryTableModifiedCadenceTypesItem,
                  String
                >(value, (value) => value.wireValue),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeEnumOptionalInput(
        map['frequency'],
        GooglePrivacyDlpV2DiscoveryTableModifiedCadenceFrequency.fromValue,
      ),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeEnumList(
          value,
          GooglePrivacyDlpV2DiscoveryTableModifiedCadenceTypesItem.fromValue,
        ),
      ),
    );
  }
}
