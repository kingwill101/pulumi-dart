// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certifiate_certificate.dart';
import 'certifiate_certificate_attribute.dart';
import 'certifiate_certificate_policy.dart';

/// Input properties used for looking up and filtering Certifiate resources.
class const CertifiateState({
  /// A `certificate` block as defined below, used to Import an existing certificate. Changing this will create a new version of the Key Vault Certificate.
  final pulumi.Input<CertifiateCertificate?>? certificate,

  /// A `certificateAttribute` block as defined below.
  final pulumi.Input<List<CertifiateCertificateAttribute>?>?
  certificateAttributes,

  /// The raw Key Vault Certificate data represented as a hexadecimal string.
  final pulumi.Input<String?>? certificateData,

  /// The Base64 encoded Key Vault Certificate data.
  final pulumi.Input<String?>? certificateDataBase64,

  /// A `certificatePolicy` block as defined below. Changing this (except the `lifetimeAction` field) will create a new version of the Key Vault Certificate.
  ///
  /// &gt; **NOTE:** When creating a Key Vault Certificate, at least one of `certificate` or `certificatePolicy` is required. Provide `certificate` to import an existing certificate, `certificatePolicy` to generate a new certificate.
  final pulumi.Input<CertifiateCertificatePolicy?>? certificatePolicy,

  /// The ID of the Key Vault where the Certificate should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? keyVaultId,

  /// Specifies the name of the Key Vault Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The (Versioned) ID for this Key Vault Certificate. This property points to a specific version of a Key Vault Certificate, as such using this won't auto-rotate values if used in other Azure Services.
  final pulumi.Input<String?>? resourceManagerId,

  /// The Versionless ID of the Key Vault Certificate. This property allows other Azure Services (that support it) to auto-rotate their value when the Key Vault Certificate is updated.
  final pulumi.Input<String?>? resourceManagerVersionlessId,

  /// The ID of the associated Key Vault Secret.
  final pulumi.Input<String?>? secretId,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The X509 Thumbprint of the Key Vault Certificate represented as a hexadecimal string.
  final pulumi.Input<String?>? thumbprint,

  /// The current version of the Key Vault Certificate.
  final pulumi.Input<String?>? version,

  /// The Base ID of the Key Vault Certificate.
  final pulumi.Input<String?>? versionlessId,

  /// The Base ID of the Key Vault Secret.
  final pulumi.Input<String?>? versionlessSecretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            CertifiateCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'certificateAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertifiateCertificateAttribute>,
            List<Map<String, dynamic>>
          >(
            certificateAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  CertifiateCertificateAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certificateData': ?certificateData,
      'certificateDataBase64': ?certificateDataBase64,
      'certificatePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            CertifiateCertificatePolicy,
            Map<String, dynamic>
          >(certificatePolicy, (value) => value.toMap()),
      'keyVaultId': ?keyVaultId,
      'name': ?name,
      'resourceManagerId': ?resourceManagerId,
      'resourceManagerVersionlessId': ?resourceManagerVersionlessId,
      'secretId': ?secretId,
      'tags': ?tags,
      'thumbprint': ?thumbprint,
      'version': ?version,
      'versionlessId': ?versionlessId,
      'versionlessSecretId': ?versionlessSecretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        CertifiateCertificate.fromMap,
      ),
      certificateAttributes: pulumi.decodeOptionalInput(
        map['certificateAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          CertifiateCertificateAttribute.fromMap,
        ),
      ),
      certificateData: pulumi.decodeOptionalInput(
        map['certificateData'],
        pulumi.decodeString,
      ),
      certificateDataBase64: pulumi.decodeOptionalInput(
        map['certificateDataBase64'],
        pulumi.decodeString,
      ),
      certificatePolicy: pulumi.decodeOptionalObjectInput(
        map['certificatePolicy'],
        CertifiateCertificatePolicy.fromMap,
      ),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceManagerId: pulumi.decodeOptionalInput(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
      resourceManagerVersionlessId: pulumi.decodeOptionalInput(
        map['resourceManagerVersionlessId'],
        pulumi.decodeString,
      ),
      secretId: pulumi.decodeOptionalInput(
        map['secretId'],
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
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      versionlessId: pulumi.decodeOptionalInput(
        map['versionlessId'],
        pulumi.decodeString,
      ),
      versionlessSecretId: pulumi.decodeOptionalInput(
        map['versionlessSecretId'],
        pulumi.decodeString,
      ),
    );
  }
}
