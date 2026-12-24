// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_description_response.dart';
import 'service_resource_description_response.dart';

/// Result data returned by getApplication.
class const GetApplicationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Internal - used by Visual Studio to setup the debugging session on the local development environment.
  final String? debugParams,

  /// User readable description of the application.
  final String? description,

  /// Describes the diagnostics definition and usage for an application resource.
  final DiagnosticsDescriptionResponse? diagnostics,

  /// Describes the health state of an application resource.
  final String? healthState,

  /// Fully qualified identifier for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// State of the resource.
  final String? provisioningState,

  /// Names of the services in the application.
  final List<String>? serviceNames,

  /// Describes the services in the application. This property is used to create or modify services of the application. On get only the name of the service is returned. The service description can be obtained by querying for the service resource.
  final List<ServiceResourceDescriptionResponse>? services,

  /// Status of the application.
  final String? status,

  /// Gives additional information about the current status of the application.
  final String? statusDetails,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,

  /// When the application's health state is not 'Ok', this additional details from service fabric Health Manager for the user to know why the application is marked unhealthy.
  final String? unhealthyEvaluation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'debugParams': ?debugParams,
      'description': ?description,
      'diagnostics': ?diagnostics?.toMap(),
      'healthState': ?healthState,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'serviceNames': ?serviceNames,
      'services': ?switch (services) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServiceResourceDescriptionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'statusDetails': ?statusDetails,
      'tags': ?tags,
      'type': ?type,
      'unhealthyEvaluation': ?unhealthyEvaluation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      debugParams: pulumi.decodeOptional(
        map['debugParams'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      diagnostics: pulumi.decodeNullableObject(
        map['diagnostics'],
        DiagnosticsDescriptionResponse.fromMap,
      ),
      healthState: pulumi.decodeOptional(
        map['healthState'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceNames: pulumi.decodeOptional(
        map['serviceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      services: pulumi.decodeOptional(
        map['services'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceResourceDescriptionResponse.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusDetails: pulumi.decodeOptional(
        map['statusDetails'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      unhealthyEvaluation: pulumi.decodeOptional(
        map['unhealthyEvaluation'],
        pulumi.decodeString,
      ),
    );
  }
}
