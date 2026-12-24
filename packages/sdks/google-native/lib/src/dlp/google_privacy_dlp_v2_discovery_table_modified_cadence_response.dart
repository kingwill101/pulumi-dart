// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The cadence at which to update data profiles when a table is modified.
class const GooglePrivacyDlpV2DiscoveryTableModifiedCadenceResponse({
  /// How frequently data profiles can be updated when tables are modified. Defaults to never.
  required final pulumi.Input<String> frequency,

  /// The type of events to consider when deciding if the table has been modified and should have the profile updated. Defaults to MODIFIED_TIMESTAMP.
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
