// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_secretmanager_get_secret_version_get_secret_version_args_doc}
/// Arguments for getSecretVersion.
/// {@endtemplate}
/// {@macro pulumi_secretmanager_get_secret_version_get_secret_version_args_doc}
class const GetSecretVersionArgs({
  /// If set to `false`, the `secretData`
  /// will not be fetched. Default is `true`.
  final pulumi.Input<bool?>? fetchSecretData,

  /// If set to `true`, the secret data is
  /// expected to be base64-encoded string.
  final pulumi.Input<bool?>? isSecretDataBase64,

  /// The project to get the secret version for. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The secret to get the secret version for.
  required final pulumi.Input<String> secret,

  /// The version of the secret to get. If it
  /// is not provided, the latest version is retrieved.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fetchSecretData': ?fetchSecretData,
      'isSecretDataBase64': ?isSecretDataBase64,
      'project': ?project,
      'secret': secret,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fetchSecretData: pulumi.decodeOptionalInput(
        map['fetchSecretData'],
        pulumi.decodeBool,
      ),
      isSecretDataBase64: pulumi.decodeOptionalInput(
        map['isSecretDataBase64'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
