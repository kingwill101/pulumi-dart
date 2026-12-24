// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkehub_v1alpha_get_namespace_gkehub_v1alpha_args_doc}
/// Arguments for getNamespace.
/// {@endtemplate}
/// {@macro pulumi_gkehub_v1alpha_get_namespace_gkehub_v1alpha_args_doc}
class const GetNamespaceGkehubV1alphaArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> namespaceId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'namespaceId': namespaceId,
      'project': ?project,
      'scopeId': scopeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
    );
  }
}
