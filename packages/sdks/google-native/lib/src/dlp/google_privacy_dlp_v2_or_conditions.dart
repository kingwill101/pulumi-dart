// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// There is an OR relationship between these attributes. They are used to determine if a table should be scanned or not in Discovery.
class const GooglePrivacyDlpV2OrConditions({
  /// Minimum age a table must have before Cloud DLP can profile it. Value must be 1 hour or greater.
  final pulumi.Input<String?>? minAge,

  /// Minimum number of rows that should be present before Cloud DLP profiles a table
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
