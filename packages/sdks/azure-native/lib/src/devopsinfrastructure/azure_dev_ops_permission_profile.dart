// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the type of Azure DevOps pool permission.
class const AzureDevOpsPermissionProfile({
  /// Group email addresses
  final pulumi.Input<List<String>?>? groups,

  /// Determines who has admin permissions to the Azure DevOps pool.
  required final pulumi.Input<dynamic> kind,

  /// User email addresses
  final pulumi.Input<List<String>?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groups': ?groups, 'kind': kind, 'users': ?users};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeInput(map['kind'], (value) => value),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
