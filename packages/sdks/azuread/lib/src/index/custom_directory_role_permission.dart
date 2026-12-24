// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomDirectoryRolePermission({
  /// A set of tasks that can be performed on a resource. For more information, see the [Permissions Reference](https://docs.microsoft.com/en-us/azure/active-directory/roles/permissions-reference) documentation.
  required final pulumi.Input<List<String>> allowedResourceActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedResourceActions': allowedResourceActions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedResourceActions: pulumi.decodeInput(
        map['allowedResourceActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
