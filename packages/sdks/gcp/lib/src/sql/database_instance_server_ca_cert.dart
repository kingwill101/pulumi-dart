// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceServerCaCert({
  /// The CA Certificate used to connect to the SQL Instance via SSL.
  final pulumi.Input<String?>? cert,

  /// The CN valid for the CA Cert.
  final pulumi.Input<String?>? commonName,

  /// Creation time of the CA Cert.
  final pulumi.Input<String?>? createTime,

  /// Expiration time of the CA Cert.
  final pulumi.Input<String?>? expirationTime,

  /// SHA Fingerprint of the CA Cert.
  final pulumi.Input<String?>? sha1Fingerprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert': ?cert,
      'commonName': ?commonName,
      'createTime': ?createTime,
      'expirationTime': ?expirationTime,
      'sha1Fingerprint': ?sha1Fingerprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeOptionalInput(map['cert'], pulumi.decodeString),
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      sha1Fingerprint: pulumi.decodeOptionalInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
    );
  }
}
