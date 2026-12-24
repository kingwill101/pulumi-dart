// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_outbound_rule_destination.dart';

/// Private Endpoint outbound rule for the managed network of a cognitive services account.
class const PrivateEndpointOutboundRule({
  /// Category of a managed network Outbound Rule of a cognitive services account.
  final pulumi.Input<dynamic>? category,

  /// Private Endpoint destination.
  final pulumi.Input<PrivateEndpointOutboundRuleDestination?>? destination,

  /// List of FQDNs associated with the private endpoint outbound rule.
  final pulumi.Input<List<String>?>? fqdns,

  /// Type of a managed network Outbound Rule of a cognitive services account.
  final pulumi.Input<dynamic>? status,

  /// Type of a managed network Outbound Rule of a cognitive services account.
  /// Expected value is 'PrivateEndpoint'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointOutboundRuleDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'fqdns': ?fqdns,
      'status': ?status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(map['category'], (value) => value),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        PrivateEndpointOutboundRuleDestination.fromMap,
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
