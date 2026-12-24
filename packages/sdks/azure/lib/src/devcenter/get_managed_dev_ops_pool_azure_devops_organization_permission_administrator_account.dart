// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedDevOpsPoolAzureDevopsOrganizationPermissionAdministratorAccount({
  /// A list of group email addresses.
  required final pulumi.Input<List<String>> groups,

  /// A list of user email addresses.
  required final pulumi.Input<List<String>> users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groups': groups, 'users': users};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      users: pulumi.decodeInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
