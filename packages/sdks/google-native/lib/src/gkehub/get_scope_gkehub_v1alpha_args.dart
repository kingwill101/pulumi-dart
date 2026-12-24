// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkehub_v1alpha_get_scope_gkehub_v1alpha_args_doc}
/// Arguments for getScope.
/// {@endtemplate}
/// {@macro pulumi_gkehub_v1alpha_get_scope_gkehub_v1alpha_args_doc}
class const GetScopeGkehubV1alphaArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'scopeId': scopeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
    );
  }
}
