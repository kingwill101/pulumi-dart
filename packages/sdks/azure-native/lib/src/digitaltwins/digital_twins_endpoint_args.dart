import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_grid.dart';
import 'event_hub.dart';
import 'service_bus.dart';

/// {@template pulumi_digitaltwins_digital_twins_endpoint_args_doc}
/// The set of arguments for DigitalTwinsEndpoint.
/// {@endtemplate}
/// {@macro pulumi_digitaltwins_digital_twins_endpoint_args_doc}
class const DigitalTwinsEndpointArgs({
  /// Name of Endpoint Resource.
  final pulumi.Input<String?>? endpointName,

  /// DigitalTwinsInstance endpoint resource properties.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group that contains the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the DigitalTwinsInstance.
  required final pulumi.Input<String> resourceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<DigitalTwinsEndpointArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<DigitalTwinsEndpointArgsPropertiesUnion>(
        properties,
        DigitalTwinsEndpointArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': ?endpointName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'endpointType' wire property.
sealed class DigitalTwinsEndpointArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DigitalTwinsEndpointArgsPropertiesUnion item => item,
    EventGrid item => DigitalTwinsEndpointArgsPropertiesUnionAsEventGrid(item),
    EventHub item => DigitalTwinsEndpointArgsPropertiesUnionAsEventHub(item),
    ServiceBus item => DigitalTwinsEndpointArgsPropertiesUnionAsServiceBus(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      DigitalTwinsEndpointArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DigitalTwinsEndpointArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'EventGrid' => DigitalTwinsEndpointArgsPropertiesUnionAsEventGrid(
      EventGrid.fromMap(map),
    ),
    'EventHub' => DigitalTwinsEndpointArgsPropertiesUnionAsEventHub(
      EventHub.fromMap(map),
    ),
    'ServiceBus' => DigitalTwinsEndpointArgsPropertiesUnionAsServiceBus(
      ServiceBus.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DigitalTwinsEndpointArgsPropertiesUnion discriminator',
    ),
  };
}

final class const DigitalTwinsEndpointArgsPropertiesUnionAsEventGrid(
  final EventGrid value,
) extends DigitalTwinsEndpointArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventGrid',
    ...value.toMap(),
  };
}

final class const DigitalTwinsEndpointArgsPropertiesUnionAsEventHub(
  final EventHub value,
) extends DigitalTwinsEndpointArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventHub',
    ...value.toMap(),
  };
}

final class const DigitalTwinsEndpointArgsPropertiesUnionAsServiceBus(
  final ServiceBus value,
) extends DigitalTwinsEndpointArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBus',
    ...value.toMap(),
  };
}
