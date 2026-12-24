// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_secretmanager_get_regional_secret_get_regional_secret_args_doc}
/// Arguments for getRegionalSecret.
/// {@endtemplate}
/// {@macro pulumi_secretmanager_get_regional_secret_get_regional_secret_args_doc}
class const GetRegionalSecretArgs({
  /// The location of the regional secret. eg us-central1
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  final pulumi.Input<String?>? project,

  /// The name of the regional secret.
  required final pulumi.Input<String> secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'secretId': secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
    );
  }
}
