// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getKnowledgeSource.
class const GetKnowledgeSourceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description of the knowledge source.
  final String? description,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The last time the knowledge source was updated.
  final String? lastRefreshedTime,

  /// The name of the resource
  final String? name,

  /// Provisioning status of the knowledge source.
  final String? provisioningState,

  /// Format or origin of the knowledge source.
  final String? sourceType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Specifies the units of time for scheduling update intervals for the knowledge source.
  final String? updateFrequency,

  /// Endpoint or location of the knowledge source.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'id': ?id,
      'lastRefreshedTime': ?lastRefreshedTime,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sourceType': ?sourceType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updateFrequency': ?updateFrequency,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastRefreshedTime: pulumi.decodeOptional(
        map['lastRefreshedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateFrequency: pulumi.decodeOptional(
        map['updateFrequency'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
