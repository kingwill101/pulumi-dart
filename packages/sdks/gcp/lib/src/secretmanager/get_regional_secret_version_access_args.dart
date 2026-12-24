// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_secretmanager_get_regional_secret_version_access_get_regional_secret_version_access_args_doc}
/// Arguments for getRegionalSecretVersionAccess.
/// {@endtemplate}
/// {@macro pulumi_secretmanager_get_regional_secret_version_access_get_regional_secret_version_access_args_doc}
class const GetRegionalSecretVersionAccessArgs({
  /// If set to 'true', the secret data is
  /// expected to be base64-encoded string.
  final pulumi.Input<bool?>? isSecretDataBase64,

  /// Location of Secret Manager regional secret resource.
  /// It must be provided when the `secret` field provided consists of only the name of the regional secret.
  final pulumi.Input<String?>? location,

  /// The project to get the secret version for. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The regional secret to get the secret version for.
  /// This can be either the reference of the regional secret as in `projects/{{project}}/locations/{{location}}/secrets/{{secret_id}}` or only the name of the regional secret as in `{{secret_id}}`. If only the name of the regional secret is provided, the location must also be provided.
  required final pulumi.Input<String> secret,

  /// The version of the regional secret to get. If it
  /// is not provided, the latest version is retrieved.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isSecretDataBase64': ?isSecretDataBase64,
      'location': ?location,
      'project': ?project,
      'secret': secret,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isSecretDataBase64: pulumi.decodeOptionalInput(
        map['isSecretDataBase64'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
