// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta_patch.dart';
import 'policy_rule_patch_rbac_authorization_k8s_io_v1alpha1.dart';

/// Role is a namespaced, logical grouping of PolicyRules that can be referenced as a unit by a RoleBinding. Deprecated in v1.17 in favor of rbac.authorization.k8s.io/v1 Role, and will no longer be served in v1.20.
class const RolePatchRbacAuthorizationK8sIoV1alpha1({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// Standard object's metadata.
  final pulumi.Input<ObjectMetaPatch?>? metadata,

  /// Rules holds all the PolicyRules for this Role
  final pulumi.Input<List<PolicyRulePatchRbacAuthorizationK8sIoV1alpha1>?>?
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectMetaPatch,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyRulePatchRbacAuthorizationK8sIoV1alpha1>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyRulePatchRbacAuthorizationK8sIoV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMetaPatch.fromMap,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyRulePatchRbacAuthorizationK8sIoV1alpha1.fromMap,
        ),
      ),
    );
  }
}
