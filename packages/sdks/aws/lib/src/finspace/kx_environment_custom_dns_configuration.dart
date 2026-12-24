// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxEnvironmentCustomDnsConfiguration({
  /// IP address of the DNS server.
  required final pulumi.Input<String> customDnsServerIp,

  /// Name of the DNS server.
  required final pulumi.Input<String> customDnsServerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDnsServerIp': customDnsServerIp,
      'customDnsServerName': customDnsServerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDnsServerIp: pulumi.decodeInput(
        map['customDnsServerIp'],
        pulumi.decodeString,
      ),
      customDnsServerName: pulumi.decodeInput(
        map['customDnsServerName'],
        pulumi.decodeString,
      ),
    );
  }
}
