// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'watchlist_user_info_response.dart';

/// Result data returned by getWatchlistItem.
class const GetWatchlistItemResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the watchlist item was created
  final String? created,

  /// Describes a user that created the watchlist item
  final WatchlistUserInfoResponse? createdBy,

  /// key-value pairs for a watchlist item entity mapping
  final dynamic entityMapping,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// A flag that indicates if the watchlist item is deleted or not
  final bool? isDeleted,

  /// key-value pairs for a watchlist item
  final dynamic itemsKeyValue,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tenantId to which the watchlist item belongs to
  final String? tenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The last time the watchlist item was updated
  final String? updated,

  /// Describes a user that updated the watchlist item
  final WatchlistUserInfoResponse? updatedBy,

  /// The id (a Guid) of the watchlist item
  final String? watchlistItemId,

  /// The type of the watchlist item
  final String? watchlistItemType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'created': ?created,
      'createdBy': ?createdBy?.toMap(),
      'entityMapping': ?entityMapping,
      'etag': ?etag,
      'id': ?id,
      'isDeleted': ?isDeleted,
      'itemsKeyValue': ?itemsKeyValue,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
      'type': ?type,
      'updated': ?updated,
      'updatedBy': ?updatedBy?.toMap(),
      'watchlistItemId': ?watchlistItemId,
      'watchlistItemType': ?watchlistItemType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      createdBy: pulumi.decodeNullableObject(
        map['createdBy'],
        WatchlistUserInfoResponse.fromMap,
      ),
      entityMapping: pulumi.decodeOptional(
        map['entityMapping'],
        (value) => value,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDeleted: pulumi.decodeOptional(map['isDeleted'], pulumi.decodeBool),
      itemsKeyValue: pulumi.decodeOptional(
        map['itemsKeyValue'],
        (value) => value,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
      updatedBy: pulumi.decodeNullableObject(
        map['updatedBy'],
        WatchlistUserInfoResponse.fromMap,
      ),
      watchlistItemId: pulumi.decodeOptional(
        map['watchlistItemId'],
        pulumi.decodeString,
      ),
      watchlistItemType: pulumi.decodeOptional(
        map['watchlistItemType'],
        pulumi.decodeString,
      ),
    );
  }
}
