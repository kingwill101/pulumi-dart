// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFeatureSpecRbacrolebindingactuation({
  /// The list of allowed custom roles (ClusterRoles). If a custom role is not part of this list, it cannot be used in a fleet scope RBACRoleBinding. If a custom role in this list is in use, it cannot be removed from the list until the scope RBACRolebindings using it are deleted.
  required final pulumi.Input<List<String>> allowedCustomRoles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedCustomRoles': allowedCustomRoles};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCustomRoles: pulumi.decodeInput(
        map['allowedCustomRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
