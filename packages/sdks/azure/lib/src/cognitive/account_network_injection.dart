// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountNetworkInjection({
  /// Specifies what features network injection applies to. The only possible value is `agent`.
  required final pulumi.Input<String> scenario,

  /// The ID of the subnet which the Agent Client is injected into.
  ///
  /// &gt; **Note:** The agent subnet must use only RFC 1918 private IPv4 address ranges. For more details, refer to the [Supported IP ranges](https://learn.microsoft.com/azure/foundry/agents/concepts/agents-networking-deep-dive#supported-ip-ranges).
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scenario': scenario, 'subnetId': subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scenario: pulumi.decodeInput(map['scenario'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
