// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_cloud_profile_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPublicCloudConnector.
class const GetPublicCloudConnectorResult({
  /// Cloud profile for AWS.
  final AwsCloudProfileResponse? awsCloudProfile,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Connector primary identifier.
  final String? connectorPrimaryIdentifier,

  /// Host cloud the public cloud connector.
  final String? hostType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The resource provisioning state.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsCloudProfile': ?awsCloudProfile?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'connectorPrimaryIdentifier': ?connectorPrimaryIdentifier,
      'hostType': ?hostType,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsCloudProfile: pulumi.decodeNullableObject(
        map['awsCloudProfile'],
        AwsCloudProfileResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectorPrimaryIdentifier: pulumi.decodeOptional(
        map['connectorPrimaryIdentifier'],
        pulumi.decodeString,
      ),
      hostType: pulumi.decodeOptional(map['hostType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
