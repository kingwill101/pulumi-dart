// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_secretmanager_secret_version_secret_version_args_doc}
/// The set of arguments for SecretVersion.
/// {@endtemplate}
/// {@macro pulumi_secretmanager_secret_version_secret_version_args_doc}
class const SecretVersionArgs({
  /// The deletion policy for the secret version. Setting `ABANDON` allows the resource
  /// to be abandoned rather than deleted. Setting `DISABLE` allows the resource to be
  /// disabled rather than deleted.
  ///
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  ///
  /// Default is `DELETE`. Possible values are:
  /// * DELETE
  /// * DISABLE
  /// * ABANDON
  /// * PREVENT
  final pulumi.Input<String?>? deletionPolicy,

  /// The current state of the SecretVersion.
  final pulumi.Input<bool?>? enabled,

  /// If set to 'true', the secret data is expected to be base64-encoded string and would be sent as is.
  final pulumi.Input<bool?>? isSecretDataBase64,

  /// The ID of the project in which the resource belongs. If it is not provided,
  /// the provider project is used
  final pulumi.Input<String?>? project,

  /// Secret Manager secret resource
  required final pulumi.Input<String> secret,

  /// The secret data. Must be no larger than 64KiB.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? secretData,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// The secret data. Must be no larger than 64KiB.
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `secretData` or `secretDataWo` can only be set.
  final pulumi.Input<String?>? secretDataWo,

  /// Triggers update of `secretDataWo` write-only. Increment this value when an update to `secretDataWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? secretDataWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'enabled': ?enabled,
      'isSecretDataBase64': ?isSecretDataBase64,
      'project': ?project,
      'secret': secret,
      'secretData': ?secretData,
      'secretDataWo': ?secretDataWo,
      'secretDataWoVersion': ?secretDataWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      isSecretDataBase64: pulumi.decodeOptionalInput(
        map['isSecretDataBase64'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
      secretData: pulumi.decodeOptionalInput(
        map['secretData'],
        pulumi.decodeString,
      ),
      secretDataWo: pulumi.decodeOptionalInput(
        map['secretDataWo'],
        pulumi.decodeString,
      ),
      secretDataWoVersion: pulumi.decodeOptionalInput(
        map['secretDataWoVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
