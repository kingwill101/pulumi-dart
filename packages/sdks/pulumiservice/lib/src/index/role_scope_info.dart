// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoleScopeInfo({
  /// Human-readable description of what the scope grants.
  required final pulumi.Input<String> description,

  /// The scope group label as shown in the Pulumi Cloud console (e.g. `Stacks`).
  required final pulumi.Input<String> groupName,

  /// The scope name (e.g. `stack:read`).
  required final pulumi.Input<String> name,

  /// The resource-type bucket the scope belongs to (e.g. `stack`, `team`).
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'groupName': groupName,
      'name': name,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
