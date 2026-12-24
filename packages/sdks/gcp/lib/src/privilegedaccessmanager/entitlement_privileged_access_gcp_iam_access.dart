// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_privileged_access_gcp_iam_access_role_binding.dart';

class const EntitlementPrivilegedAccessGcpIamAccess({
  /// Name of the resource.
  required final pulumi.Input<String> resource,

  /// The type of this resource.
  required final pulumi.Input<String> resourceType,

  /// Role bindings to be created on successful grant.
  /// Structure is documented below.
  required final pulumi.Input<
    List<EntitlementPrivilegedAccessGcpIamAccessRoleBinding>
  >
  roleBindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource': resource,
      'resourceType': resourceType,
      'roleBindings':
          pulumi.Input.mapInputValue<
            List<EntitlementPrivilegedAccessGcpIamAccessRoleBinding>,
            List<Map<String, dynamic>>
          >(
            roleBindings,
            (value) =>
                pulumi.Input.encodeList<
                  EntitlementPrivilegedAccessGcpIamAccessRoleBinding,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      roleBindings: pulumi.decodeInput(
        map['roleBindings'],
        (value) => pulumi.decodeObjectList(
          value,
          EntitlementPrivilegedAccessGcpIamAccessRoleBinding.fromMap,
        ),
      ),
    );
  }
}
