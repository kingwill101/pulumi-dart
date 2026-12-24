// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networksecurity_v1beta1_get_firewall_endpoint_args_doc}
/// Arguments for getFirewallEndpoint.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_get_firewall_endpoint_args_doc}
class const GetFirewallEndpointArgs({
  required final pulumi.Input<String> firewallEndpointId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallEndpointId': firewallEndpointId,
      'location': location,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallEndpointId: pulumi.decodeInput(
        map['firewallEndpointId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
