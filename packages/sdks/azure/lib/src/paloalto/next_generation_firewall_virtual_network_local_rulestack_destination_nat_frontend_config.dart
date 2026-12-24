// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NextGenerationFirewallVirtualNetworkLocalRulestackDestinationNatFrontendConfig({
  /// The port on which to receive traffic.
  required final pulumi.Input<int> port,

  /// The ID of the Public IP Address on which to receive traffic.
  ///
  /// &gt; **Note:** This must be an Azure Public IP address ID also specified in the `publicIpAddressIds` list.
  required final pulumi.Input<String> publicIpAddressId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': port,
      'publicIpAddressId': publicIpAddressId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      publicIpAddressId: pulumi.decodeInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
    );
  }
}
