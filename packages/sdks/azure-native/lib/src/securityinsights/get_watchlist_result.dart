// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'watchlist_user_info_response.dart';

/// Result data returned by getWatchlist.
class const GetWatchlistResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The content type of the raw content. Example : text/csv or text/tsv
  final String? contentType,

  /// The time the watchlist was created
  final String? created,

  /// Describes a user that created the watchlist
  final WatchlistUserInfoResponse? createdBy,

  /// The default duration of a watchlist (in ISO 8601 duration format)
  final String? defaultDuration,

  /// A description of the watchlist
  final String? description,

  /// The display name of the watchlist
  final String? displayName,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// A flag that indicates if the watchlist is deleted or not
  final bool? isDeleted,

  /// The search key is used to optimize query performance when using watchlists for joins with other data. For example, enable a column with IP addresses to be the designated SearchKey field, then use this field as the key field when joining to other event data by IP address.
  final String? itemsSearchKey,

  /// List of labels relevant to this watchlist
  final List<String>? labels,

  /// The name of the resource
  final String? name,

  /// The number of lines in a csv/tsv content to skip before the header
  final int? numberOfLinesToSkip,

  /// The provider of the watchlist
  final String? provider,

  /// Describes provisioning state
  final String? provisioningState,

  /// The raw content that represents to watchlist items to create. In case of csv/tsv content type, it's the content of the file that will parsed by the endpoint
  final String? rawContent,

  /// The filename of the watchlist, called 'source'
  final String? source,

  /// The sourceType of the watchlist
  final String? sourceType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tenantId where the watchlist belongs to
  final String? tenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The last time the watchlist was updated
  final String? updated,

  /// Describes a user that updated the watchlist
  final WatchlistUserInfoResponse? updatedBy,

  /// The status of the Watchlist upload : New, InProgress or Complete. **Note** : When a Watchlist upload status is InProgress, the Watchlist cannot be deleted
  final String? uploadStatus,

  /// The alias of the watchlist
  final String? watchlistAlias,

  /// The id (a Guid) of the watchlist
  final String? watchlistId,

  /// The type of the watchlist
  final String? watchlistType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'contentType': ?contentType,
      'created': ?created,
      'createdBy': ?createdBy?.toMap(),
      'defaultDuration': ?defaultDuration,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'id': ?id,
      'isDeleted': ?isDeleted,
      'itemsSearchKey': ?itemsSearchKey,
      'labels': ?labels,
      'name': ?name,
      'numberOfLinesToSkip': ?numberOfLinesToSkip,
      'provider': ?provider,
      'provisioningState': ?provisioningState,
      'rawContent': ?rawContent,
      'source': ?source,
      'sourceType': ?sourceType,
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
      'type': ?type,
      'updated': ?updated,
      'updatedBy': ?updatedBy?.toMap(),
      'uploadStatus': ?uploadStatus,
      'watchlistAlias': ?watchlistAlias,
      'watchlistId': ?watchlistId,
      'watchlistType': ?watchlistType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      createdBy: pulumi.decodeNullableObject(
        map['createdBy'],
        WatchlistUserInfoResponse.fromMap,
      ),
      defaultDuration: pulumi.decodeOptional(
        map['defaultDuration'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDeleted: pulumi.decodeOptional(map['isDeleted'], pulumi.decodeBool),
      itemsSearchKey: pulumi.decodeOptional(
        map['itemsSearchKey'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numberOfLinesToSkip: pulumi.decodeOptional(
        map['numberOfLinesToSkip'],
        pulumi.decodeInt,
      ),
      provider: pulumi.decodeOptional(map['provider'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rawContent: pulumi.decodeOptional(map['rawContent'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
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
      uploadStatus: pulumi.decodeOptional(
        map['uploadStatus'],
        pulumi.decodeString,
      ),
      watchlistAlias: pulumi.decodeOptional(
        map['watchlistAlias'],
        pulumi.decodeString,
      ),
      watchlistId: pulumi.decodeOptional(
        map['watchlistId'],
        pulumi.decodeString,
      ),
      watchlistType: pulumi.decodeOptional(
        map['watchlistType'],
        pulumi.decodeString,
      ),
    );
  }
}
