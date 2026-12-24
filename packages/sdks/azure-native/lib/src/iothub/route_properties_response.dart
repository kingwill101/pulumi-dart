// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a routing rule that your IoT hub uses to route messages to endpoints.
class const RoutePropertiesResponse({
  /// The condition that is evaluated to apply the routing rule. If no condition is provided, it evaluates to true by default. For grammar, see: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-query-language
  final pulumi.Input<String?>? condition,

  /// The list of endpoints to which messages that satisfy the condition are routed. Currently only one endpoint is allowed.
  required final pulumi.Input<List<String>> endpointNames,

  /// Used to specify whether a route is enabled.
  required final pulumi.Input<bool> isEnabled,

  /// The name of the route. The name can only include alphanumeric characters, periods, underscores, hyphens, has a maximum length of 64 characters, and must be unique.
  required final pulumi.Input<String> name,

  /// The source that the routing rule is to be applied to, such as DeviceMessages.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'endpointNames': endpointNames,
      'isEnabled': isEnabled,
      'name': name,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      endpointNames: pulumi.decodeInput(
        map['endpointNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
