// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionViewerMtlsConfigTrustStoreConfig({
  /// Whether to advertise the trust store CA names to clients. Defaults to `false`.
  final pulumi.Input<bool?>? advertiseTrustStoreCaNames,

  /// Whether to ignore certificate expiry for viewer mTLS. Defaults to `false`.
  final pulumi.Input<bool?>? ignoreCertificateExpiry,

  /// Identifier of the trust store to use for viewer mTLS.
  required final pulumi.Input<String> trustStoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertiseTrustStoreCaNames': ?advertiseTrustStoreCaNames,
      'ignoreCertificateExpiry': ?ignoreCertificateExpiry,
      'trustStoreId': trustStoreId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertiseTrustStoreCaNames: pulumi.decodeOptionalInput(
        map['advertiseTrustStoreCaNames'],
        pulumi.decodeBool,
      ),
      ignoreCertificateExpiry: pulumi.decodeOptionalInput(
        map['ignoreCertificateExpiry'],
        pulumi.decodeBool,
      ),
      trustStoreId: pulumi.decodeInput(
        map['trustStoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
