// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Reference to DNS forwarding ruleset and associated virtual network link.
class const VirtualNetworkDnsForwardingRulesetResponse({
  /// DNS Forwarding Ruleset Resource ID.
  final pulumi.Input<String?>? id,

  /// The reference to the virtual network link.
  final pulumi.Input<SubResourceResponse?>? virtualNetworkLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'virtualNetworkLink':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(virtualNetworkLink, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      virtualNetworkLink: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkLink'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
