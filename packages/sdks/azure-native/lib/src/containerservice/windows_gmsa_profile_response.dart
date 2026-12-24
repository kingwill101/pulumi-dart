// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Windows gMSA Profile in the managed cluster.
class const WindowsGmsaProfileResponse({
  /// Specifies the DNS server for Windows gMSA. &lt;br&gt;&lt;br&gt; Set it to empty if you have configured the DNS server in the vnet which is used to create the managed cluster.
  final pulumi.Input<String?>? dnsServer,

  /// Whether to enable Windows gMSA. Specifies whether to enable Windows gMSA in the managed cluster.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the root domain name for Windows gMSA. &lt;br&gt;&lt;br&gt; Set it to empty if you have configured the DNS server in the vnet which is used to create the managed cluster.
  final pulumi.Input<String?>? rootDomainName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServer': ?dnsServer,
      'enabled': ?enabled,
      'rootDomainName': ?rootDomainName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServer: pulumi.decodeOptionalInput(
        map['dnsServer'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      rootDomainName: pulumi.decodeOptionalInput(
        map['rootDomainName'],
        pulumi.decodeString,
      ),
    );
  }
}
