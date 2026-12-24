// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capability_configuration_argo_cd_rbac_role_mapping_identity.dart';

class const CapabilityConfigurationArgoCdRbacRoleMapping({
  /// List of identities. See `identity` below.
  required final pulumi.Input<
    List<CapabilityConfigurationArgoCdRbacRoleMappingIdentity>
  >
  identities,

  /// ArgoCD role. Valid values: `ADMIN`, `EDITOR`, `VIEWER`.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identities':
          pulumi.Input.mapInputValue<
            List<CapabilityConfigurationArgoCdRbacRoleMappingIdentity>,
            List<Map<String, dynamic>>
          >(
            identities,
            (value) =>
                pulumi.Input.encodeList<
                  CapabilityConfigurationArgoCdRbacRoleMappingIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identities: pulumi.decodeInput(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          CapabilityConfigurationArgoCdRbacRoleMappingIdentity.fromMap,
        ),
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
