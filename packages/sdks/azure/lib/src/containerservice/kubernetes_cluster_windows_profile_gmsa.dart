// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterWindowsProfileGmsa({
  /// Specifies the DNS server for Windows gMSA. Set this to an empty string if you have configured the DNS server in the VNet which was used to create the managed cluster.
  required final pulumi.Input<String> dnsServer,

  /// Specifies the root domain name for Windows gMSA. Set this to an empty string if you have configured the DNS server in the VNet which was used to create the managed cluster.
  ///
  /// &gt; **Note:** The properties `dnsServer` and `rootDomain` must both either be set or unset, i.e. empty.
  required final pulumi.Input<String> rootDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dnsServer': dnsServer, 'rootDomain': rootDomain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServer: pulumi.decodeInput(map['dnsServer'], pulumi.decodeString),
      rootDomain: pulumi.decodeInput(map['rootDomain'], pulumi.decodeString),
    );
  }
}
