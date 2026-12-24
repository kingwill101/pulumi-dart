// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration and status of a managed SSL certificate.
class const SslCertificateManagedSslCertificateResponseComputeBeta({
  /// [Output only] Detailed statuses of the domains specified for managed certificate resource.
  required final pulumi.Input<Map<String, String>> domainStatus,

  /// The domains for which a managed SSL certificate will be generated. Each Google-managed SSL certificate supports up to the [maximum number of domains per Google-managed SSL certificate](/load-balancing/docs/quotas#ssl_certificates).
  required final pulumi.Input<List<String>> domains,

  /// [Output only] Status of the managed certificate resource.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainStatus': domainStatus,
      'domains': domains,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainStatus: pulumi.decodeInput(
        map['domainStatus'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
