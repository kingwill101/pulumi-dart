// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainAssociationCertificateSettings({
  /// DNS records for certificate verification in a space-delimited format (`&lt;record&gt; CNAME &lt;target&gt;`).
  final pulumi.Input<String?>? certificateVerificationDnsRecord,

  /// ARN for the custom certificate.
  /// Required when `type` is `CUSTOM`.
  final pulumi.Input<String?>? customCertificateArn,

  /// The certificate type.
  /// Valid values are `AMPLIFY_MANAGED` and `CUSTOM`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateVerificationDnsRecord': ?certificateVerificationDnsRecord,
      'customCertificateArn': ?customCertificateArn,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateVerificationDnsRecord: pulumi.decodeOptionalInput(
        map['certificateVerificationDnsRecord'],
        pulumi.decodeString,
      ),
      customCertificateArn: pulumi.decodeOptionalInput(
        map['customCertificateArn'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
