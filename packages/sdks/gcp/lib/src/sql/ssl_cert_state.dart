// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SslCert resources.
class const SslCertState({
  /// The actual certificate data for this client certificate.
  final pulumi.Input<String?>? cert,

  /// The serial number extracted from the certificate data.
  final pulumi.Input<String?>? certSerialNumber,

  /// The common name to be used in the certificate to identify the
  /// client. Constrained to [a-zA-Z.-_ ]+. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? commonName,

  /// The time when the certificate was created in RFC 3339 format,
  /// for example 2012-11-15T16:19:00.094Z.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The time when the certificate expires in RFC 3339 format,
  /// for example 2012-11-15T16:19:00.094Z.
  final pulumi.Input<String?>? expirationTime,

  /// The name of the Cloud SQL instance. Changing this
  /// forces a new resource to be created.
  final pulumi.Input<String?>? instance,

  /// The private key associated with the client certificate.
  final pulumi.Input<String?>? privateKey,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The CA cert of the server this client cert was generated from.
  final pulumi.Input<String?>? serverCaCert,

  /// The SHA1 Fingerprint of the certificate.
  final pulumi.Input<String?>? sha1Fingerprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert': ?cert,
      'certSerialNumber': ?certSerialNumber,
      'commonName': ?commonName,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'expirationTime': ?expirationTime,
      'instance': ?instance,
      'privateKey': ?privateKey,
      'project': ?project,
      'serverCaCert': ?serverCaCert,
      'sha1Fingerprint': ?sha1Fingerprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeOptionalInput(map['cert'], pulumi.decodeString),
      certSerialNumber: pulumi.decodeOptionalInput(
        map['certSerialNumber'],
        pulumi.decodeString,
      ),
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serverCaCert: pulumi.decodeOptionalInput(
        map['serverCaCert'],
        pulumi.decodeString,
      ),
      sha1Fingerprint: pulumi.decodeOptionalInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
    );
  }
}
