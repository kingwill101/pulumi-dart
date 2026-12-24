// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerServicePublicDomainNamesCertificate({
  /// Name of the certificate.
  required final pulumi.Input<String> certificateName,

  /// List of domain names for the certificate.
  required final pulumi.Input<List<String>> domainNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': certificateName,
      'domainNames': domainNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      domainNames: pulumi.decodeInput(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
