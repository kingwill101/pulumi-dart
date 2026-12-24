import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_grid_response.dart';
import 'event_hub_response.dart';
import 'service_bus_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDigitalTwinsEndpoint.
class const GetDigitalTwinsEndpointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource identifier.
  final String? id,

  /// Extension resource name.
  final String? name,

  /// DigitalTwinsInstance endpoint resource properties.
  final dynamic properties,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The resource type.
  final String? type,
}) {
  /// Typed view of [properties].
  GetDigitalTwinsEndpointResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetDigitalTwinsEndpointResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'endpointType' wire property.
sealed class GetDigitalTwinsEndpointResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDigitalTwinsEndpointResultPropertiesUnion item => item,
    EventGridResponse item =>
      GetDigitalTwinsEndpointResultPropertiesUnionAsEventGridResponse(item),
    EventHubResponse item =>
      GetDigitalTwinsEndpointResultPropertiesUnionAsEventHubResponse(item),
    ServiceBusResponse item =>
      GetDigitalTwinsEndpointResultPropertiesUnionAsServiceBusResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetDigitalTwinsEndpointResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetDigitalTwinsEndpointResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'EventGrid' =>
      GetDigitalTwinsEndpointResultPropertiesUnionAsEventGridResponse(
        EventGridResponse.fromMap(map),
      ),
    'EventHub' =>
      GetDigitalTwinsEndpointResultPropertiesUnionAsEventHubResponse(
        EventHubResponse.fromMap(map),
      ),
    'ServiceBus' =>
      GetDigitalTwinsEndpointResultPropertiesUnionAsServiceBusResponse(
        ServiceBusResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetDigitalTwinsEndpointResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetDigitalTwinsEndpointResultPropertiesUnionAsEventGridResponse(
  final EventGridResponse value,
) extends GetDigitalTwinsEndpointResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventGrid',
    ...value.toMap(),
  };
}

final class const GetDigitalTwinsEndpointResultPropertiesUnionAsEventHubResponse(
  final EventHubResponse value,
) extends GetDigitalTwinsEndpointResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'EventHub',
    ...value.toMap(),
  };
}

final class const GetDigitalTwinsEndpointResultPropertiesUnionAsServiceBusResponse(
  final ServiceBusResponse value,
) extends GetDigitalTwinsEndpointResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'ServiceBus',
    ...value.toMap(),
  };
}
