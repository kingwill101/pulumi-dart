// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_fallback_route_fallback_route_args_doc}
/// The set of arguments for FallbackRoute.
/// {@endtemplate}
/// {@macro pulumi_iot_fallback_route_fallback_route_args_doc}
class const FallbackRouteArgs({
  /// The condition that is evaluated to apply the routing rule. For grammar, see: &lt;https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-query-language&gt;. Defaults to `true`.
  final pulumi.Input<String?>? condition,

  /// Used to specify whether the fallback route is enabled.
  required final pulumi.Input<bool> enabled,

  /// The endpoints to which messages that satisfy the condition are routed. Currently only 1 endpoint is allowed.
  required final pulumi.Input<String> endpointNames,

  /// The name of the IoTHub to which this Fallback Route belongs. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubName,

  /// The name of the resource group under which the IotHub Storage Container Endpoint resource has to be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The source that the routing rule is to be applied to. Possible values include: `DeviceConnectionStateEvents`, `DeviceJobLifecycleEvents`, `DeviceLifecycleEvents`, `DeviceMessages`, `DigitalTwinChangeEvents`, `Invalid`, `TwinChangeEvents`. Defaults to `DeviceMessages`.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'enabled': enabled,
      'endpointNames': endpointNames,
      'iothubName': iothubName,
      'resourceGroupName': resourceGroupName,
      'source': ?source,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
