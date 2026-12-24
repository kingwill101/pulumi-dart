// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerMutualAuthentication({
  /// Valid values are `off` and `on`.
  final pulumi.Input<String?>? advertiseTrustStoreCaNames,

  /// Whether client certificate expiry is ignored.
  /// Default is `false`.
  final pulumi.Input<bool?>? ignoreClientCertificateExpiry,

  /// Valid values are `off`, `passthrough`, and `verify`.
  required final pulumi.Input<String> mode,

  /// ARN of the elbv2 Trust Store.
  final pulumi.Input<String?>? trustStoreArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertiseTrustStoreCaNames': ?advertiseTrustStoreCaNames,
      'ignoreClientCertificateExpiry': ?ignoreClientCertificateExpiry,
      'mode': mode,
      'trustStoreArn': ?trustStoreArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertiseTrustStoreCaNames: pulumi.decodeOptionalInput(
        map['advertiseTrustStoreCaNames'],
        pulumi.decodeString,
      ),
      ignoreClientCertificateExpiry: pulumi.decodeOptionalInput(
        map['ignoreClientCertificateExpiry'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      trustStoreArn: pulumi.decodeOptionalInput(
        map['trustStoreArn'],
        pulumi.decodeString,
      ),
    );
  }
}
