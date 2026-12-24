// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkehub_v1alpha_scope_gkehub_v1alpha_args_doc}
/// The set of arguments for Scope.
/// {@endtemplate}
/// {@macro pulumi_gkehub_v1alpha_scope_gkehub_v1alpha_args_doc}
class const ScopeGkehubV1alphaArgs({
  /// Optional. Labels for this Scope.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The resource name for the scope `projects/{project}/locations/{location}/scopes/{scope}`
  final pulumi.Input<String?>? name,

  /// Optional. Scope-level cluster namespace labels. For the member clusters bound to the Scope, these labels are applied to each namespace under the Scope. Scope-level labels take precedence over Namespace-level labels (`namespace_labels` in the Fleet Namespace resource) if they share a key. Keys and values must be Kubernetes-conformant.
  final pulumi.Input<Map<String, String>?>? namespaceLabels,
  final pulumi.Input<String?>? project,

  /// Required. Client chosen ID for the Scope. `scope_id` must be a ????
  required final pulumi.Input<String> scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'namespaceLabels': ?namespaceLabels,
      'project': ?project,
      'scopeId': scopeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceLabels: pulumi.decodeOptionalInput(
        map['namespaceLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
    );
  }
}
