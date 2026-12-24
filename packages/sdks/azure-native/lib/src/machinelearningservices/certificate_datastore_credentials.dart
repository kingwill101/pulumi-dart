// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_datastore_secrets.dart';

/// Certificate datastore credentials configuration.
class const CertificateDatastoreCredentials({
  /// Authority URL used for authentication.
  final pulumi.Input<String?>? authorityUrl,

  /// [Required] Service principal client ID.
  required final pulumi.Input<String> clientId,

  /// Enum to determine the datastore credentials type.
  /// Expected value is 'Certificate'.
  required final pulumi.Input<String> credentialsType,

  /// Resource the service principal has access to.
  final pulumi.Input<String?>? resourceUrl,

  /// [Required] Service principal secrets.
  required final pulumi.Input<CertificateDatastoreSecrets> secrets,

  /// [Required] ID of the tenant to which the service principal belongs.
  required final pulumi.Input<String> tenantId,

  /// [Required] Thumbprint of the certificate used for authentication.
  required final pulumi.Input<String> thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorityUrl': ?authorityUrl,
      'clientId': clientId,
      'credentialsType': credentialsType,
      'resourceUrl': ?resourceUrl,
      'secrets':
          pulumi.Input.mapInputValue<
            CertificateDatastoreSecrets,
            Map<String, dynamic>
          >(secrets, (value) => value.toMap()),
      'tenantId': tenantId,
      'thumbprint': thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorityUrl: pulumi.decodeOptionalInput(
        map['authorityUrl'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      credentialsType: pulumi.decodeInput(
        map['credentialsType'],
        pulumi.decodeString,
      ),
      resourceUrl: pulumi.decodeOptionalInput(
        map['resourceUrl'],
        pulumi.decodeString,
      ),
      secrets: pulumi.decodeObjectInput(
        map['secrets'],
        CertificateDatastoreSecrets.fromMap,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
    );
  }
}
