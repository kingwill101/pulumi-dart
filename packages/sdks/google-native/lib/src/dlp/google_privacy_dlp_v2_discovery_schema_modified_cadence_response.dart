// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The cadence at which to update data profiles when a schema is modified.
class const GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceResponse({
  /// How frequently profiles may be updated when schemas are modified. Defaults to monthly.
  required final pulumi.Input<String> frequency,

  /// The type of events to consider when deciding if the table's schema has been modified and should have the profile updated. Defaults to NEW_COLUMNS.
  required final pulumi.Input<List<String>> types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'frequency': frequency, 'types': types};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      types: pulumi.decodeInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
