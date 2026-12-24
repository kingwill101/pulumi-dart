// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVolumeBucketWithServerServer({
  required final pulumi.Input<String> certificatePem,

  /// The DNS name that resolves to the bucket endpoint IP address.
  required final pulumi.Input<String> fqdn,

  /// The action that runs when a certificate rotation conflicts with an existing certificate.
  required final pulumi.Input<String> onCertificateConflictAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePem': certificatePem,
      'fqdn': fqdn,
      'onCertificateConflictAction': onCertificateConflictAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePem: pulumi.decodeInput(
        map['certificatePem'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      onCertificateConflictAction: pulumi.decodeInput(
        map['onCertificateConflictAction'],
        pulumi.decodeString,
      ),
    );
  }
}
