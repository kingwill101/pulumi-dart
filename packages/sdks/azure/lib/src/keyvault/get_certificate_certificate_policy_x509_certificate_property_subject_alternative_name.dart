// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCertificateCertificatePolicyX509CertificatePropertySubjectAlternativeName({
  /// A list of alternative DNS names (FQDNs) identified by the Certificate.
  required final pulumi.Input<List<String>> dnsNames,

  /// A list of email addresses identified by this Certificate.
  required final pulumi.Input<List<String>> emails,

  /// A list of User Principal Names identified by the Certificate.
  required final pulumi.Input<List<String>> upns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsNames': dnsNames,
      'emails': emails,
      'upns': upns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsNames: pulumi.decodeInput(
        map['dnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emails: pulumi.decodeInput(
        map['emails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      upns: pulumi.decodeInput(
        map['upns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
