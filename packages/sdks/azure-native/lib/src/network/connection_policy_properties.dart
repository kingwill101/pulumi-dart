// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_configuration.dart';

/// Properties of the ConnectionPolicy resource.
class const ConnectionPolicyProperties({
  /// Enable internet security.
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final pulumi.Input<RoutingConfiguration?>? routingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableInternetSecurity': ?enableInternetSecurity,
      'routingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingConfiguration,
            Map<String, dynamic>
          >(routingConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInternetSecurity: pulumi.decodeOptionalInput(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      routingConfiguration: pulumi.decodeOptionalObjectInput(
        map['routingConfiguration'],
        RoutingConfiguration.fromMap,
      ),
    );
  }
}
