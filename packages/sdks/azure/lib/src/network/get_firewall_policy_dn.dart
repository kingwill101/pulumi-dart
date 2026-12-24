// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallPolicyDn({
  required final pulumi.Input<bool> networkRuleFqdnEnabled,
  required final pulumi.Input<bool> proxyEnabled,
  required final pulumi.Input<List<String>> servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkRuleFqdnEnabled': networkRuleFqdnEnabled,
      'proxyEnabled': proxyEnabled,
      'servers': servers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkRuleFqdnEnabled: pulumi.decodeInput(
        map['networkRuleFqdnEnabled'],
        pulumi.decodeBool,
      ),
      proxyEnabled: pulumi.decodeInput(map['proxyEnabled'], pulumi.decodeBool),
      servers: pulumi.decodeInput(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
