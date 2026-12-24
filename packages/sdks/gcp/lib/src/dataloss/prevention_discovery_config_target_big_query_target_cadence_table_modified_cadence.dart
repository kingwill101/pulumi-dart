// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetBigQueryTargetCadenceTableModifiedCadence({
  /// How frequently data profiles can be updated when tables are modified. Defaults to never.
  /// Possible values are: `UPDATE_FREQUENCY_NEVER`, `UPDATE_FREQUENCY_DAILY`, `UPDATE_FREQUENCY_MONTHLY`.
  final pulumi.Input<String?>? frequency,

  /// The type of events to consider when deciding if the table has been modified and should have the profile updated. Defaults to MODIFIED_TIMESTAMP
  /// Each value may be one of: `TABLE_MODIFIED_TIMESTAMP`.
  final pulumi.Input<List<String>?>? types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'frequency': ?frequency, 'types': ?types};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
