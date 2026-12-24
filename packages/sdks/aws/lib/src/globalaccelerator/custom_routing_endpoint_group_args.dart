// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_routing_endpoint_group_destination_configuration.dart';
import 'custom_routing_endpoint_group_endpoint_configuration.dart';

/// {@template pulumi_globalaccelerator_custom_routing_endpoint_group_custom_routing_endpoint_group_args_doc}
/// The set of arguments for CustomRoutingEndpointGroup.
/// {@endtemplate}
/// {@macro pulumi_globalaccelerator_custom_routing_endpoint_group_custom_routing_endpoint_group_args_doc}
class const CustomRoutingEndpointGroupArgs({
  /// Port ranges and protocols for all endpoints in a custom routing endpoint group to accept client traffic on. See `destinationConfiguration` below.
  required final pulumi.Input<
    List<CustomRoutingEndpointGroupDestinationConfiguration>
  >
  destinationConfigurations,

  /// Endpoint objects. See `endpointConfiguration` below.
  final pulumi.Input<List<CustomRoutingEndpointGroupEndpointConfiguration>?>?
  endpointConfigurations,

  /// AWS Region where the custom routing endpoint group is located.
  final pulumi.Input<String?>? endpointGroupRegion,

  /// ARN of the custom routing listener.
  required final pulumi.Input<String> listenerArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationConfigurations':
          pulumi.Input.mapInputValue<
            List<CustomRoutingEndpointGroupDestinationConfiguration>,
            List<Map<String, dynamic>>
          >(
            destinationConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  CustomRoutingEndpointGroupDestinationConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endpointConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomRoutingEndpointGroupEndpointConfiguration>,
            List<Map<String, dynamic>>
          >(
            endpointConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  CustomRoutingEndpointGroupEndpointConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endpointGroupRegion': ?endpointGroupRegion,
      'listenerArn': listenerArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationConfigurations: pulumi.decodeInput(
        map['destinationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomRoutingEndpointGroupDestinationConfiguration.fromMap,
        ),
      ),
      endpointConfigurations: pulumi.decodeOptionalInput(
        map['endpointConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomRoutingEndpointGroupEndpointConfiguration.fromMap,
        ),
      ),
      endpointGroupRegion: pulumi.decodeOptionalInput(
        map['endpointGroupRegion'],
        pulumi.decodeString,
      ),
      listenerArn: pulumi.decodeInput(map['listenerArn'], pulumi.decodeString),
    );
  }
}
