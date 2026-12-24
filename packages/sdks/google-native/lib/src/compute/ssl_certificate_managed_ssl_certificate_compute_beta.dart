// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration and status of a managed SSL certificate.
class const SslCertificateManagedSslCertificateComputeBeta({
  /// The domains for which a managed SSL certificate will be generated. Each Google-managed SSL certificate supports up to the [maximum number of domains per Google-managed SSL certificate](/load-balancing/docs/quotas#ssl_certificates).
  final pulumi.Input<List<String>?>? domains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domains': ?domains};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
