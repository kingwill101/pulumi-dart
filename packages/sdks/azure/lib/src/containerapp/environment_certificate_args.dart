// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_certificate_certificate_key_vault.dart';

/// {@template pulumi_containerapp_environment_certificate_environment_certificate_args_doc}
/// The set of arguments for EnvironmentCertificate.
/// {@endtemplate}
/// {@macro pulumi_containerapp_environment_certificate_environment_certificate_args_doc}
class const EnvironmentCertificateArgs({
  /// The Certificate Private Key as a base64 encoded PFX or PEM. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** One of `certificateBlobBase64` and `certificateKeyVault` must be set.
  final pulumi.Input<String?>? certificateBlobBase64,

  /// A `certificateKeyVault` block as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** one of `certificateBlobBase64` and `certificateKeyVault` must be set.
  final pulumi.Input<EnvironmentCertificateCertificateKeyVault?>?
  certificateKeyVault,

  /// The password for the Certificate. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** required if `certificateBlobBase64` is specified.
  final pulumi.Input<String?>? certificatePassword,

  /// The Container App Managed Environment ID to configure this Certificate on. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerAppEnvironmentId,

  /// The name of the Container Apps Environment Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateBlobBase64': ?certificateBlobBase64,
      'certificateKeyVault':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentCertificateCertificateKeyVault,
            Map<String, dynamic>
          >(certificateKeyVault, (value) => value.toMap()),
      'certificatePassword': ?certificatePassword,
      'containerAppEnvironmentId': containerAppEnvironmentId,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateBlobBase64: pulumi.decodeOptionalInput(
        map['certificateBlobBase64'],
        pulumi.decodeString,
      ),
      certificateKeyVault: pulumi.decodeOptionalObjectInput(
        map['certificateKeyVault'],
        EnvironmentCertificateCertificateKeyVault.fromMap,
      ),
      certificatePassword: pulumi.decodeOptionalInput(
        map['certificatePassword'],
        pulumi.decodeString,
      ),
      containerAppEnvironmentId: pulumi.decodeInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
