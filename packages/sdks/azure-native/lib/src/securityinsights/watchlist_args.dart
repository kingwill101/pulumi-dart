// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'watchlist_user_info.dart';

/// {@template pulumi_securityinsights_watchlist_args_doc}
/// The set of arguments for Watchlist.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_watchlist_args_doc}
class const WatchlistArgs({
  /// The content type of the raw content. Example : text/csv or text/tsv
  final pulumi.Input<String?>? contentType,

  /// The time the watchlist was created
  final pulumi.Input<String?>? created,

  /// Describes a user that created the watchlist
  final pulumi.Input<WatchlistUserInfo?>? createdBy,

  /// The default duration of a watchlist (in ISO 8601 duration format)
  final pulumi.Input<String?>? defaultDuration,

  /// A description of the watchlist
  final pulumi.Input<String?>? description,

  /// The display name of the watchlist
  required final pulumi.Input<String> displayName,

  /// A flag that indicates if the watchlist is deleted or not
  final pulumi.Input<bool?>? isDeleted,

  /// The search key is used to optimize query performance when using watchlists for joins with other data. For example, enable a column with IP addresses to be the designated SearchKey field, then use this field as the key field when joining to other event data by IP address.
  required final pulumi.Input<String> itemsSearchKey,

  /// List of labels relevant to this watchlist
  final pulumi.Input<List<String>?>? labels,

  /// The number of lines in a csv/tsv content to skip before the header
  final pulumi.Input<int?>? numberOfLinesToSkip,

  /// The provider of the watchlist
  required final pulumi.Input<String> provider,

  /// The raw content that represents to watchlist items to create. In case of csv/tsv content type, it's the content of the file that will parsed by the endpoint
  final pulumi.Input<String?>? rawContent,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The filename of the watchlist, called 'source'
  final pulumi.Input<String?>? source,

  /// The sourceType of the watchlist
  final pulumi.Input<dynamic>? sourceType,

  /// The tenantId where the watchlist belongs to
  final pulumi.Input<String?>? tenantId,

  /// The last time the watchlist was updated
  final pulumi.Input<String?>? updated,

  /// Describes a user that updated the watchlist
  final pulumi.Input<WatchlistUserInfo?>? updatedBy,

  /// The status of the Watchlist upload : New, InProgress or Complete. **Note** : When a Watchlist upload status is InProgress, the Watchlist cannot be deleted
  final pulumi.Input<String?>? uploadStatus,

  /// The alias of the watchlist
  final pulumi.Input<String?>? watchlistAlias,

  /// The id (a Guid) of the watchlist
  final pulumi.Input<String?>? watchlistId,

  /// The type of the watchlist
  final pulumi.Input<String?>? watchlistType,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'created': ?created,
      'createdBy':
          ?pulumi.Input.mapOptionalInputValue<
            WatchlistUserInfo,
            Map<String, dynamic>
          >(createdBy, (value) => value.toMap()),
      'defaultDuration': ?defaultDuration,
      'description': ?description,
      'displayName': displayName,
      'isDeleted': ?isDeleted,
      'itemsSearchKey': itemsSearchKey,
      'labels': ?labels,
      'numberOfLinesToSkip': ?numberOfLinesToSkip,
      'provider': provider,
      'rawContent': ?rawContent,
      'resourceGroupName': resourceGroupName,
      'source': ?source,
      'sourceType': ?sourceType,
      'tenantId': ?tenantId,
      'updated': ?updated,
      'updatedBy':
          ?pulumi.Input.mapOptionalInputValue<
            WatchlistUserInfo,
            Map<String, dynamic>
          >(updatedBy, (value) => value.toMap()),
      'uploadStatus': ?uploadStatus,
      'watchlistAlias': ?watchlistAlias,
      'watchlistId': ?watchlistId,
      'watchlistType': ?watchlistType,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      createdBy: pulumi.decodeOptionalObjectInput(
        map['createdBy'],
        WatchlistUserInfo.fromMap,
      ),
      defaultDuration: pulumi.decodeOptionalInput(
        map['defaultDuration'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      isDeleted: pulumi.decodeOptionalInput(
        map['isDeleted'],
        pulumi.decodeBool,
      ),
      itemsSearchKey: pulumi.decodeInput(
        map['itemsSearchKey'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      numberOfLinesToSkip: pulumi.decodeOptionalInput(
        map['numberOfLinesToSkip'],
        pulumi.decodeInt,
      ),
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
      rawContent: pulumi.decodeOptionalInput(
        map['rawContent'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        (value) => value,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeString),
      updatedBy: pulumi.decodeOptionalObjectInput(
        map['updatedBy'],
        WatchlistUserInfo.fromMap,
      ),
      uploadStatus: pulumi.decodeOptionalInput(
        map['uploadStatus'],
        pulumi.decodeString,
      ),
      watchlistAlias: pulumi.decodeOptionalInput(
        map['watchlistAlias'],
        pulumi.decodeString,
      ),
      watchlistId: pulumi.decodeOptionalInput(
        map['watchlistId'],
        pulumi.decodeString,
      ),
      watchlistType: pulumi.decodeOptionalInput(
        map['watchlistType'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
