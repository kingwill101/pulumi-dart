// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_endpoint_resource_properties.dart';

/// {@template pulumi_recommendationsservice_service_endpoint_args_doc}
/// The set of arguments for ServiceEndpoint.
/// {@endtemplate}
/// {@macro pulumi_recommendationsservice_service_endpoint_args_doc}
class const ServiceEndpointArgs({
  /// The name of the RecommendationsService Account resource.
  required final pulumi.Input<String> accountName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// ServiceEndpoint resource properties.
  final pulumi.Input<ServiceEndpointResourceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the ServiceEndpoint resource.
  final pulumi.Input<String?>? serviceEndpointName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceEndpointResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceEndpointName': ?serviceEndpointName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ServiceEndpointResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceEndpointName: pulumi.decodeOptionalInput(
        map['serviceEndpointName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
