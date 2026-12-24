// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_tag_outbound_rule_destination.dart';

/// Service Tag outbound rule for the managed network of a cognitive services account.
class const ServiceTagOutboundRule({
  /// Category of a managed network Outbound Rule of a cognitive services account.
  final pulumi.Input<dynamic>? category,

  /// Service Tag destination.
  final pulumi.Input<ServiceTagOutboundRuleDestination?>? destination,

  /// Type of a managed network Outbound Rule of a cognitive services account.
  final pulumi.Input<dynamic>? status,

  /// Type of a managed network Outbound Rule of a cognitive services account.
  /// Expected value is 'ServiceTag'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTagOutboundRuleDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'status': ?status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(map['category'], (value) => value),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        ServiceTagOutboundRuleDestination.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
