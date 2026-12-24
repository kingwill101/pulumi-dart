// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta.dart';
import 'aggregation_rule_rbac_authorization_k8s_io_v1alpha1.dart';
import 'policy_rule_rbac_authorization_k8s_io_v1alpha1.dart';

/// {@template pulumi_rbac_authorization_k8s_io_v1alpha1_cluster_role_rbac_authorization_k8s_io_v1alpha1_args_doc}
/// The set of arguments for ClusterRole.
/// {@endtemplate}
/// {@macro pulumi_rbac_authorization_k8s_io_v1alpha1_cluster_role_rbac_authorization_k8s_io_v1alpha1_args_doc}
class const ClusterRoleRbacAuthorizationK8sIoV1alpha1Args({
  /// AggregationRule is an optional field that describes how to build the Rules for this ClusterRole. If AggregationRule is set, then the Rules are controller managed and direct changes to Rules will be stomped by the controller.
  final pulumi.Input<AggregationRuleRbacAuthorizationK8sIoV1alpha1?>?
  aggregationRule,

  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// Standard object's metadata.
  final pulumi.Input<ObjectMeta?>? metadata,

  /// Rules holds all the PolicyRules for this ClusterRole
  final pulumi.Input<List<PolicyRuleRbacAuthorizationK8sIoV1alpha1>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationRule':
          ?pulumi.Input.mapOptionalInputValue<
            AggregationRuleRbacAuthorizationK8sIoV1alpha1,
            Map<String, dynamic>
          >(aggregationRule, (value) => value.toMap()),
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<ObjectMeta, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyRuleRbacAuthorizationK8sIoV1alpha1>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyRuleRbacAuthorizationK8sIoV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationRule: pulumi.decodeOptionalObjectInput(
        map['aggregationRule'],
        AggregationRuleRbacAuthorizationK8sIoV1alpha1.fromMap,
      ),
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMeta.fromMap,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyRuleRbacAuthorizationK8sIoV1alpha1.fromMap,
        ),
      ),
    );
  }
}
