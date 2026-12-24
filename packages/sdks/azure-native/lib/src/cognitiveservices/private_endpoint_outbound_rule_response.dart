// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_outbound_rule_destination_response.dart';

/// Private Endpoint outbound rule for the managed network of a cognitive services account.
class const PrivateEndpointOutboundRuleResponse({
  /// Category of a managed network Outbound Rule of a cognitive services account.
  final pulumi.Input<String?>? category,

  /// Private Endpoint destination.
  final pulumi.Input<PrivateEndpointOutboundRuleDestinationResponse?>?
  destination,

  /// Error information about an outbound rule of a cognitive services account if RuleStatus is failed.
  required final pulumi.Input<String> errorInformation,

  /// List of FQDNs associated with the private endpoint outbound rule.
  final pulumi.Input<List<String>?>? fqdns,
  required final pulumi.Input<List<String>> parentRuleNames,

  /// Type of a managed network Outbound Rule of a cognitive services account.
  final pulumi.Input<String?>? status,

  /// Type of a managed network Outbound Rule of a cognitive services account.
  /// Expected value is 'PrivateEndpoint'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointOutboundRuleDestinationResponse,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'errorInformation': errorInformation,
      'fqdns': ?fqdns,
      'parentRuleNames': parentRuleNames,
      'status': ?status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        PrivateEndpointOutboundRuleDestinationResponse.fromMap,
      ),
      errorInformation: pulumi.decodeInput(
        map['errorInformation'],
        pulumi.decodeString,
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parentRuleNames: pulumi.decodeInput(
        map['parentRuleNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
