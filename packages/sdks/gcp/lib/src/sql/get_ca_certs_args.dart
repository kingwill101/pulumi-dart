// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_ca_certs_get_ca_certs_args_doc}
/// Arguments for getCaCerts.
/// {@endtemplate}
/// {@macro pulumi_sql_get_ca_certs_get_ca_certs_args_doc}
class const GetCaCertsArgs({
  /// The name or self link of the instance.
  required final pulumi.Input<String> instance,

  /// The ID of the project in which the resource belongs. If `project` is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instance': instance, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
