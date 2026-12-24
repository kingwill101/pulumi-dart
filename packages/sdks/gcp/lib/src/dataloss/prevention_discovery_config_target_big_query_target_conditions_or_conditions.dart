// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetBigQueryTargetConditionsOrConditions({
  /// Duration format. The minimum age a table must have before Cloud DLP can profile it. Value greater than 1.
  final pulumi.Input<String?>? minAge,

  /// Minimum number of rows that should be present before Cloud DLP profiles as a table.
  final pulumi.Input<int?>? minRowCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minAge': ?minAge, 'minRowCount': ?minRowCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minAge: pulumi.decodeOptionalInput(map['minAge'], pulumi.decodeString),
      minRowCount: pulumi.decodeOptionalInput(
        map['minRowCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
