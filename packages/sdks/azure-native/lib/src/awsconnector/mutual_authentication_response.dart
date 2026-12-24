// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of MutualAuthentication
class const MutualAuthenticationResponse({
  /// Indicates whether expired client certificates are ignored.
  final pulumi.Input<bool?>? ignoreClientCertificateExpiry,

  /// The client certificate handling method. Options are ``off``, ``passthrough`` or ``verify``. The default value is ``off``.
  final pulumi.Input<String?>? mode,

  /// The Amazon Resource Name (ARN) of the trust store.
  final pulumi.Input<String?>? trustStoreArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreClientCertificateExpiry': ?ignoreClientCertificateExpiry,
      'mode': ?mode,
      'trustStoreArn': ?trustStoreArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreClientCertificateExpiry: pulumi.decodeOptionalInput(
        map['ignoreClientCertificateExpiry'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      trustStoreArn: pulumi.decodeOptionalInput(
        map['trustStoreArn'],
        pulumi.decodeString,
      ),
    );
  }
}
