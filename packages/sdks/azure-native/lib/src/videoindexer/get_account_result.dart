// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'storage_services_for_put_request_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAccount.
class GetAccountResult {
  /// The account's data-plane ID. This can be set only when connecting an existing classic account
  final String? accountId;

  /// The account's name
  final String? accountName;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Managed service identity (system assigned and/or user assigned identities)
  final ManagedServiceIdentityResponse? identity;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// Gets the status of the account at the time the operation was called.
  final String? provisioningState;

  /// The storage services details
  final StorageServicesForPutRequestResponse? storageServices;

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The account's tenant id
  final String? tenantId;

  /// An integer representing the total seconds that have been indexed on the account
  final int? totalSecondsIndexed;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetAccountResult].
  /// [accountId] The account's data-plane ID. This can be set only when connecting an existing classic account
  /// [accountName] The account's name
  /// [azureApiVersion] The Azure API version of the resource.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] Managed service identity (system assigned and/or user assigned identities)
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [provisioningState] Gets the status of the account at the time the operation was called.
  /// [storageServices] The storage services details
  /// [systemData] The system meta data relating to this resource.
  /// [tags] Resource tags.
  /// [tenantId] The account's tenant id
  /// [totalSecondsIndexed] An integer representing the total seconds that have been indexed on the account
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    String? accountId,
    this.accountName,
    this.azureApiVersion,
    this.id,
    this.identity,
    this.location,
    this.name,
    this.provisioningState,
    this.storageServices,
    this.systemData,
    this.tags,
    this.tenantId,
    this.totalSecondsIndexed,
    this.type,
  }) : accountId = accountId ?? '00000000-0000-0000-0000-000000000000';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountName': ?accountName,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'storageServices': ?storageServices?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tenantId': ?tenantId,
      'totalSecondsIndexed': ?totalSecondsIndexed,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageServices: pulumi.decodeNullableObject(
        map['storageServices'],
        StorageServicesForPutRequestResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      totalSecondsIndexed: pulumi.decodeOptional(
        map['totalSecondsIndexed'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
