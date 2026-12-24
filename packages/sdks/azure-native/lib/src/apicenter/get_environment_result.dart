// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_server_response.dart';
import 'onboarding_response.dart';
import 'system_data_response.dart';

/// Result data returned by getEnvironment.
class const GetEnvironmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The custom metadata defined for API catalog entities.
  final dynamic customProperties,

  /// The environment description.
  final String? description,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Environment kind.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// Environment onboarding information
  final OnboardingResponse? onboarding,

  /// Server information of the environment.
  final EnvironmentServerResponse? server,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Environment title.
  final String? title,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customProperties': ?customProperties,
      'description': ?description,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'onboarding': ?onboarding?.toMap(),
      'server': ?server?.toMap(),
      'systemData': ?systemData?.toMap(),
      'title': ?title,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customProperties: pulumi.decodeOptional(
        map['customProperties'],
        (value) => value,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      onboarding: pulumi.decodeNullableObject(
        map['onboarding'],
        OnboardingResponse.fromMap,
      ),
      server: pulumi.decodeNullableObject(
        map['server'],
        EnvironmentServerResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
