// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Route destination.
class const RoutingRuleRouteDestinationResponse({
  /// Destination address.
  required final pulumi.Input<String> destinationAddress,

  /// Destination type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAddress': destinationAddress,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationAddress: pulumi.decodeInput(
        map['destinationAddress'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
