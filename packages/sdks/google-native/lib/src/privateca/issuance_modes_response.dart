// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IssuanceModes specifies the allowed ways in which Certificates may be requested from this CaPool.
class const IssuanceModesResponse({
  /// Optional. When true, allows callers to create Certificates by specifying a CertificateConfig.
  required final pulumi.Input<bool> allowConfigBasedIssuance,

  /// Optional. When true, allows callers to create Certificates by specifying a CSR.
  required final pulumi.Input<bool> allowCsrBasedIssuance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowConfigBasedIssuance': allowConfigBasedIssuance,
      'allowCsrBasedIssuance': allowCsrBasedIssuance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowConfigBasedIssuance: pulumi.decodeInput(
        map['allowConfigBasedIssuance'],
        pulumi.decodeBool,
      ),
      allowCsrBasedIssuance: pulumi.decodeInput(
        map['allowCsrBasedIssuance'],
        pulumi.decodeBool,
      ),
    );
  }
}
