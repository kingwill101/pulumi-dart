// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate.dart';
import 'certificate_certificate_policy.dart';

/// {@template pulumi_keyvault_certificate_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_keyvault_certificate_certificate_args_doc}
class const CertificateArgs({
  /// A `certificate` block as defined below, used to Import an existing certificate. Changing this will create a new version of the Key Vault Certificate.
  final pulumi.Input<CertificateCertificate?>? certificate,

  /// A `certificatePolicy` block as defined below. Changing this (except the `lifetimeAction` field) will create a new version of the Key Vault Certificate.
  ///
  /// &gt; **NOTE:** When creating a Key Vault Certificate, at least one of `certificate` or `certificatePolicy` is required. Provide `certificate` to import an existing certificate, `certificatePolicy` to generate a new certificate.
  final pulumi.Input<CertificateCertificatePolicy?>? certificatePolicy,

  /// The ID of the Key Vault where the Certificate should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyVaultId,

  /// Specifies the name of the Key Vault Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'certificatePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateCertificatePolicy,
            Map<String, dynamic>
          >(certificatePolicy, (value) => value.toMap()),
      'keyVaultId': keyVaultId,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        CertificateCertificate.fromMap,
      ),
      certificatePolicy: pulumi.decodeOptionalObjectInput(
        map['certificatePolicy'],
        CertificateCertificatePolicy.fromMap,
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
