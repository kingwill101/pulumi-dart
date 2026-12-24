// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a DNS certificate challenge.
class const CertDnsChallengeResponse({
  /// The domain name upon which the DNS challenge must be satisfied.
  required final pulumi.Input<String> domainName,

  /// The value that must be present as a TXT record on the domain name to satisfy the challenge.
  required final pulumi.Input<String> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domainName': domainName, 'token': token};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
    );
  }
}
