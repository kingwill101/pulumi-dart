// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_component_proactive_detection_configuration_properties_response.dart';

/// Result data returned by getProactiveDetectionConfiguration.
class const GetProactiveDetectionConfigurationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure resource Id
  final String? id,

  /// Resource location
  final String? location,

  /// Azure resource name
  final String? name,

  /// Properties that define a ProactiveDetection configuration.
  final ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesResponse?
  properties,

  /// Azure resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        ApplicationInsightsComponentProactiveDetectionConfigurationPropertiesResponse
            .fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
