// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateValidationOption({
  /// Fully qualified domain name (FQDN) in the certificate.
  required final pulumi.Input<String> domainName,

  /// Domain name that you want ACM to use to send you validation emails. This domain name is the suffix of the email addresses that you want ACM to use. This must be the same as the `domainName` value or a superdomain of the `domainName` value. For example, if you request a certificate for `"testing.example.com"`, you can specify `"example.com"` for this value.
  required final pulumi.Input<String> validationDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'validationDomain': validationDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      validationDomain: pulumi.decodeInput(
        map['validationDomain'],
        pulumi.decodeString,
      ),
    );
  }
}
