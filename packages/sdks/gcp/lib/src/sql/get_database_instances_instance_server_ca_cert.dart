// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceServerCaCert({
  /// The CA Certificate used to connect to the SQL Instance via SSL.
  required final pulumi.Input<String> cert,

  /// The CN valid for the CA Cert.
  required final pulumi.Input<String> commonName,

  /// Creation time of the CA Cert.
  required final pulumi.Input<String> createTime,

  /// Expiration time of the CA Cert.
  required final pulumi.Input<String> expirationTime,

  /// SHA Fingerprint of the CA Cert.
  required final pulumi.Input<String> sha1Fingerprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert': cert,
      'commonName': commonName,
      'createTime': createTime,
      'expirationTime': expirationTime,
      'sha1Fingerprint': sha1Fingerprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeInput(map['cert'], pulumi.decodeString),
      commonName: pulumi.decodeInput(map['commonName'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      expirationTime: pulumi.decodeInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      sha1Fingerprint: pulumi.decodeInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
    );
  }
}
