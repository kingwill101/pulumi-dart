// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_provider_parameters_azure_file_response.dart';

/// Result data returned by getVolume.
class const GetVolumeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// This type describes a volume provided by an Azure Files file share.
  final VolumeProviderParametersAzureFileResponse? azureFileParameters,

  /// User readable description of the volume.
  final String? description,

  /// Fully qualified identifier for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provider of the volume.
  final String? provider,

  /// State of the resource.
  final String? provisioningState,

  /// Status of the volume.
  final String? status,

  /// Gives additional information about the current status of the volume.
  final String? statusDetails,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureFileParameters': ?azureFileParameters?.toMap(),
      'description': ?description,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provider': ?provider,
      'provisioningState': ?provisioningState,
      'status': ?status,
      'statusDetails': ?statusDetails,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureFileParameters: pulumi.decodeNullableObject(
        map['azureFileParameters'],
        VolumeProviderParametersAzureFileResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provider: pulumi.decodeOptional(map['provider'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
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
    );
  }
}
