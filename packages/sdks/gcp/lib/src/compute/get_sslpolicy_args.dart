// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_sslpolicy_get_sslpolicy_args_doc}
/// Arguments for getSSLPolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_get_sslpolicy_get_sslpolicy_args_doc}
class const GetSSLPolicyArgs({
  /// The name of the SSL Policy.
  ///
  /// - - -
  required final pulumi.Input<String> name,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
