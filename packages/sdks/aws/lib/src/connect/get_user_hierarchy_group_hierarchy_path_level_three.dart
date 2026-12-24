// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserHierarchyGroupHierarchyPathLevelThree({
  /// ARN of the hierarchy group.
  required final pulumi.Input<String> arn,

  /// The identifier of the hierarchy group.
  required final pulumi.Input<String> id,

  /// Returns information on a specific hierarchy group by name
  ///
  /// &gt; **NOTE:** `instanceId` and one of either `name` or `hierarchyGroupId` is required.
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
