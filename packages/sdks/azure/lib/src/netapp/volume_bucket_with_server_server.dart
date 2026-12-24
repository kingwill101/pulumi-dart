// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeBucketWithServerServer({
  /// Base64-encoded PEM blob containing the server certificate concatenated with the private key. Used when the certificate is supplied directly instead of via Key Vault. Mutually exclusive with `keyVault`.
  final pulumi.Input<String?>? certificatePem,

  /// The DNS name that resolves to the bucket endpoint IP address.
  required final pulumi.Input<String> fqdn,

  /// Behaviour when an existing certificate already matches during a certificate rotation. Possible values are `Update` and `Fail`. Defaults to `Fail`.
  final pulumi.Input<String?>? onCertificateConflictAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePem': ?certificatePem,
      'fqdn': fqdn,
      'onCertificateConflictAction': ?onCertificateConflictAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePem: pulumi.decodeOptionalInput(
        map['certificatePem'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      onCertificateConflictAction: pulumi.decodeOptionalInput(
        map['onCertificateConflictAction'],
        pulumi.decodeString,
      ),
    );
  }
}
