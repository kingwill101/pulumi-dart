// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificatePolicyX509CertificatePropertiesSubjectAlternativeNames({
  /// A list of alternative DNS names (FQDNs) identified by the Certificate.
  final pulumi.Input<List<String>?>? dnsNames,

  /// A list of email addresses identified by this Certificate.
  final pulumi.Input<List<String>?>? emails,

  /// A list of User Principal Names identified by the Certificate.
  final pulumi.Input<List<String>?>? upns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsNames': ?dnsNames,
      'emails': ?emails,
      'upns': ?upns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsNames: pulumi.decodeOptionalInput(
        map['dnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emails: pulumi.decodeOptionalInput(
        map['emails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      upns: pulumi.decodeOptionalInput(
        map['upns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
