// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_routing_endpoint_group_destination_configuration.dart';
import 'custom_routing_endpoint_group_endpoint_configuration.dart';

/// Input properties used for looking up and filtering CustomRoutingEndpointGroup resources.
class const CustomRoutingEndpointGroupState({
  /// ARN of the custom routing endpoint group.
  final pulumi.Input<String?>? arn,

  /// Port ranges and protocols for all endpoints in a custom routing endpoint group to accept client traffic on. See `destinationConfiguration` below.
  final pulumi.Input<List<CustomRoutingEndpointGroupDestinationConfiguration>?>?
  destinationConfigurations,

  /// Endpoint objects. See `endpointConfiguration` below.
  final pulumi.Input<List<CustomRoutingEndpointGroupEndpointConfiguration>?>?
  endpointConfigurations,

  /// AWS Region where the custom routing endpoint group is located.
  final pulumi.Input<String?>? endpointGroupRegion,

  /// ARN of the custom routing listener.
  final pulumi.Input<String?>? listenerArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'destinationConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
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
      'listenerArn': ?listenerArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      destinationConfigurations: pulumi.decodeOptionalInput(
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
      listenerArn: pulumi.decodeOptionalInput(
        map['listenerArn'],
        pulumi.decodeString,
      ),
    );
  }
}
