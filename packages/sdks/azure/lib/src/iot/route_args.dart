// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_route_route_args_doc}
/// The set of arguments for Route.
/// {@endtemplate}
/// {@macro pulumi_iot_route_route_args_doc}
class const RouteArgs({
  /// The condition that is evaluated to apply the routing rule. For grammar, see: &lt;https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-query-language&gt;. Defaults to `true`.
  final pulumi.Input<String?>? condition,

  /// Specifies whether a route is enabled.
  required final pulumi.Input<bool> enabled,

  /// The list of endpoints to which messages that satisfy the condition are routed. Currently only one endpoint is allowed.
  required final pulumi.Input<String> endpointNames,

  /// The name of the IoTHub to which this Route belongs. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubName,

  /// The name of the route. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group under which the IotHub Route resource has to be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The source that the routing rule is to be applied to. Possible values include: `DeviceConnectionStateEvents`, `DeviceJobLifecycleEvents`, `DeviceLifecycleEvents`, `DeviceMessages`, `DigitalTwinChangeEvents`, `Invalid`, `TwinChangeEvents`.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'enabled': enabled,
      'endpointNames': endpointNames,
      'iothubName': iothubName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      endpointNames: pulumi.decodeInput(
        map['endpointNames'],
        pulumi.decodeString,
      ),
      iothubName: pulumi.decodeInput(map['iothubName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
