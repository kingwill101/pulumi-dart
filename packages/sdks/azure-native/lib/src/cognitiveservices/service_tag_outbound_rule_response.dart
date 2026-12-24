// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_tag_outbound_rule_destination_response.dart';

/// Service Tag outbound rule for the managed network of a cognitive services account.
class const ServiceTagOutboundRuleResponse({
  /// Category of a managed network Outbound Rule of a cognitive services account.
  final pulumi.Input<String?>? category,

  /// Service Tag destination.
  final pulumi.Input<ServiceTagOutboundRuleDestinationResponse?>? destination,

  /// Error information about an outbound rule of a cognitive services account if RuleStatus is failed.
  required final pulumi.Input<String> errorInformation,
  required final pulumi.Input<List<String>> parentRuleNames,

  /// Type of a managed network Outbound Rule of a cognitive services account.
  final pulumi.Input<String?>? status,

  /// Type of a managed network Outbound Rule of a cognitive services account.
  /// Expected value is 'ServiceTag'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTagOutboundRuleDestinationResponse,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'errorInformation': errorInformation,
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
        ServiceTagOutboundRuleDestinationResponse.fromMap,
      ),
      errorInformation: pulumi.decodeInput(
        map['errorInformation'],
        pulumi.decodeString,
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
