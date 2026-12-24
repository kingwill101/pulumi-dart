// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getManagedPrivateEndpoint.
class const GetManagedPrivateEndpointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The groupId in which the managed private endpoint is created.
  final String? groupId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The ARM resource ID of the resource for which the managed private endpoint is created.
  final String? privateLinkResourceId,

  /// The region of the resource to which the managed private endpoint is created.
  final String? privateLinkResourceRegion,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// The user request message.
  final String? requestMessage,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'groupId': ?groupId,
      'id': ?id,
      'name': ?name,
      'privateLinkResourceId': ?privateLinkResourceId,
      'privateLinkResourceRegion': ?privateLinkResourceRegion,
      'provisioningState': ?provisioningState,
      'requestMessage': ?requestMessage,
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
      groupId: pulumi.decodeOptional(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateLinkResourceId: pulumi.decodeOptional(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      privateLinkResourceRegion: pulumi.decodeOptional(
        map['privateLinkResourceRegion'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeOptional(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
