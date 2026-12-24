// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkedOperationRuleResponse({
  /// Depends on types.
  final pulumi.Input<List<String>?>? dependsOnTypes,

  /// The linked action.
  required final pulumi.Input<String> linkedAction,

  /// The linked operation.
  required final pulumi.Input<String> linkedOperation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOnTypes': ?dependsOnTypes,
      'linkedAction': linkedAction,
      'linkedOperation': linkedOperation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOnTypes: pulumi.decodeOptionalInput(
        map['dependsOnTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      linkedAction: pulumi.decodeInput(
        map['linkedAction'],
        pulumi.decodeString,
      ),
      linkedOperation: pulumi.decodeInput(
        map['linkedOperation'],
        pulumi.decodeString,
      ),
    );
  }
}
