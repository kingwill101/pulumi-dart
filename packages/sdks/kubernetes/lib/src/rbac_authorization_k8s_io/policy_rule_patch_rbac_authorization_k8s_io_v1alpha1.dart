// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PolicyRule holds information that describes a policy rule, but does not contain information about who the rule applies to or which namespace the rule applies to.
class const PolicyRulePatchRbacAuthorizationK8sIoV1alpha1({
  /// APIGroups is the name of the APIGroup that contains the resources.  If multiple API groups are specified, any action requested against one of the enumerated resources in any API group will be allowed.
  final pulumi.Input<List<String>?>? apiGroups,

  /// NonResourceURLs is a set of partial urls that a user should have access to.  *s are allowed, but only as the full, final step in the path This name is intentionally different than the internal type so that the DefaultConvert works nicely and because the ordering may be different. Since non-resource URLs are not namespaced, this field is only applicable for ClusterRoles referenced from a ClusterRoleBinding. Rules can either apply to API resources (such as "pods" or "secrets") or non-resource URL paths (such as "/api"),  but not both.
  final pulumi.Input<List<String>?>? nonResourceURLs,

  /// ResourceNames is an optional white list of names that the rule applies to.  An empty set means that everything is allowed.
  final pulumi.Input<List<String>?>? resourceNames,

  /// Resources is a list of resources this rule applies to.  ResourceAll represents all resources.
  final pulumi.Input<List<String>?>? resources,

  /// Verbs is a list of Verbs that apply to ALL the ResourceKinds and AttributeRestrictions contained in this rule.  VerbAll represents all kinds.
  final pulumi.Input<List<String>?>? verbs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiGroups': ?apiGroups,
      'nonResourceURLs': ?nonResourceURLs,
      'resourceNames': ?resourceNames,
      'resources': ?resources,
      'verbs': ?verbs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiGroups: pulumi.decodeOptionalInput(
        map['apiGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nonResourceURLs: pulumi.decodeOptionalInput(
        map['nonResourceURLs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceNames: pulumi.decodeOptionalInput(
        map['resourceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verbs: pulumi.decodeOptionalInput(
        map['verbs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
