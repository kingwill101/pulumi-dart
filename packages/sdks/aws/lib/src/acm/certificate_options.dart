// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateOptions({
  /// Whether certificate details should be added to a certificate transparency log. Valid values are `ENABLED` or `DISABLED`. See https://docs.aws.amazon.com/acm/latest/userguide/acm-concepts.html#concept-transparency for more details. This argument applies to Amazon-issued and private CA certificates. It **conflicts with** `privateKey` / `privateKeyWo`, so it cannot be set on imported certificates. Imported certificates are not managed by ACM issuance, so ACM does not control their certificate transparency logging.
  final pulumi.Input<String?>? certificateTransparencyLoggingPreference,

  /// Whether the certificate can be exported. Valid values are `ENABLED` or `DISABLED` (default). **Note** Issuing an exportable certificate is subject to additional charges. See [AWS Certificate Manager pricing](https://aws.amazon.com/certificate-manager/pricing/) for more details.
  final pulumi.Input<String?>? export,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateTransparencyLoggingPreference':
          ?certificateTransparencyLoggingPreference,
      'export': ?export,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateTransparencyLoggingPreference: pulumi.decodeOptionalInput(
        map['certificateTransparencyLoggingPreference'],
        pulumi.decodeString,
      ),
      export: pulumi.decodeOptionalInput(map['export'], pulumi.decodeString),
    );
  }
}
