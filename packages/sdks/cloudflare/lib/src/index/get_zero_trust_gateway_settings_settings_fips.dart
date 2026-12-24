// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewaySettingsSettingsFips({
  /// Enforce cipher suites and TLS versions compliant with FIPS 140-2.
  required final pulumi.Input<bool> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tls': tls};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(tls: pulumi.decodeInput(map['tls'], pulumi.decodeBool));
  }
}
