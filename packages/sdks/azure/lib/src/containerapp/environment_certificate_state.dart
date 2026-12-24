// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_certificate_certificate_key_vault.dart';

/// Input properties used for looking up and filtering EnvironmentCertificate resources.
class const EnvironmentCertificateState({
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
  final pulumi.Input<String?>? containerAppEnvironmentId,

  /// The expiration date for the Certificate.
  final pulumi.Input<String?>? expirationDate,

  /// The date of issue for the Certificate.
  final pulumi.Input<String?>? issueDate,

  /// The Certificate Issuer.
  final pulumi.Input<String?>? issuer,

  /// The name of the Container Apps Environment Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Subject Name for the Certificate.
  final pulumi.Input<String?>? subjectName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Thumbprint of the Certificate.
  final pulumi.Input<String?>? thumbprint,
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
      'containerAppEnvironmentId': ?containerAppEnvironmentId,
      'expirationDate': ?expirationDate,
      'issueDate': ?issueDate,
      'issuer': ?issuer,
      'name': ?name,
      'subjectName': ?subjectName,
      'tags': ?tags,
      'thumbprint': ?thumbprint,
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
      containerAppEnvironmentId: pulumi.decodeOptionalInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      issueDate: pulumi.decodeOptionalInput(
        map['issueDate'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subjectName: pulumi.decodeOptionalInput(
        map['subjectName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
