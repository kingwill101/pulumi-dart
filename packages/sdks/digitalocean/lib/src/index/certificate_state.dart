// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Certificate resources.
class const CertificateState({
  /// The full PEM-formatted trust chain
  /// between the certificate authority's certificate and your domain's TLS
  /// certificate. Only valid when type is `custom`.
  final pulumi.Input<String?>? certificateChain,

  /// List of fully qualified domain names (FQDNs) for
  /// which the certificate will be issued. The domains must be managed using
  /// DigitalOcean's DNS. Only valid when type is `letsEncrypt`.
  final pulumi.Input<List<String>?>? domains,

  /// The contents of a PEM-formatted public
  /// TLS certificate. Only valid when type is `custom`.
  final pulumi.Input<String?>? leafCertificate,

  /// The name of the certificate for identification.
  final pulumi.Input<String?>? name,

  /// The expiration date of the certificate
  final pulumi.Input<String?>? notAfter,

  /// The contents of a PEM-formatted private-key
  /// corresponding to the SSL certificate. Only valid when type is `custom`.
  final pulumi.Input<String?>? privateKey,

  /// The SHA-1 fingerprint of the certificate
  final pulumi.Input<String?>? sha1Fingerprint,
  final pulumi.Input<String?>? state,

  /// The type of certificate to provision. Can be either
  /// `custom` or `letsEncrypt`. Defaults to `custom`.
  final pulumi.Input<dynamic>? type,

  /// The UUID of the certificate
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateChain': ?certificateChain,
      'domains': ?domains,
      'leafCertificate': ?leafCertificate,
      'name': ?name,
      'notAfter': ?notAfter,
      'privateKey': ?privateKey,
      'sha1Fingerprint': ?sha1Fingerprint,
      'state': ?state,
      'type': ?type,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateChain: pulumi.decodeOptionalInput(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      leafCertificate: pulumi.decodeOptionalInput(
        map['leafCertificate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notAfter: pulumi.decodeOptionalInput(
        map['notAfter'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      sha1Fingerprint: pulumi.decodeOptionalInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
