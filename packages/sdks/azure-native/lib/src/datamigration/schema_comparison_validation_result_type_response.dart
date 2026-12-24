// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description about the errors happen while performing migration validation
class const SchemaComparisonValidationResultTypeResponse({
  /// Name of the object that has the difference
  final pulumi.Input<String?>? objectName,

  /// Type of the object that has the difference. e.g (Table/View/StoredProcedure)
  final pulumi.Input<String?>? objectType,

  /// Update action type with respect to target
  final pulumi.Input<String?>? updateAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectName': ?objectName,
      'objectType': ?objectType,
      'updateAction': ?updateAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectName: pulumi.decodeOptionalInput(
        map['objectName'],
        pulumi.decodeString,
      ),
      objectType: pulumi.decodeOptionalInput(
        map['objectType'],
        pulumi.decodeString,
      ),
      updateAction: pulumi.decodeOptionalInput(
        map['updateAction'],
        pulumi.decodeString,
      ),
    );
  }
}
