// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetCloudSqlTargetGenerationCadenceSchemaModifiedCadence({
  /// Frequency to regenerate data profiles when the schema is modified. Defaults to monthly.
  /// Possible values are: `UPDATE_FREQUENCY_NEVER`, `UPDATE_FREQUENCY_DAILY`, `UPDATE_FREQUENCY_MONTHLY`.
  final pulumi.Input<String?>? frequency,

  /// The types of schema modifications to consider. Defaults to NEW_COLUMNS.
  /// Each value may be one of: `NEW_COLUMNS`, `REMOVED_COLUMNS`.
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
