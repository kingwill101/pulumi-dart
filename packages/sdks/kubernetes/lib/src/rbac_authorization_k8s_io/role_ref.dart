// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RoleRef contains information that points to the role being used
class const RoleRef({
  /// apiGroup is the group for the resource being referenced
  final pulumi.Input<String?>? apiGroup,

  /// kind is the type of resource being referenced
  required final pulumi.Input<String> kind,

  /// name is the name of resource being referenced
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiGroup': ?apiGroup, 'kind': kind, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiGroup: pulumi.decodeOptionalInput(
        map['apiGroup'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
