// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserHierarchyStructureHierarchyStructureLevelThree({
  /// ARN of the hierarchy level.
  required final pulumi.Input<String> arn,

  /// The identifier of the hierarchy level.
  required final pulumi.Input<String> id,

  /// Name of the user hierarchy level. Must not be more than 50 characters.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'id': id, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
