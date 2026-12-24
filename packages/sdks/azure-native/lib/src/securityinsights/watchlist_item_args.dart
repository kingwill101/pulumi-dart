// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'watchlist_user_info.dart';

/// {@template pulumi_securityinsights_watchlist_item_args_doc}
/// The set of arguments for WatchlistItem.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_watchlist_item_args_doc}
class const WatchlistItemArgs({
  /// The time the watchlist item was created
  final pulumi.Input<String?>? created,

  /// Describes a user that created the watchlist item
  final pulumi.Input<WatchlistUserInfo?>? createdBy,

  /// key-value pairs for a watchlist item entity mapping
  final pulumi.Input<dynamic>? entityMapping,

  /// A flag that indicates if the watchlist item is deleted or not
  final pulumi.Input<bool?>? isDeleted,

  /// key-value pairs for a watchlist item
  required final pulumi.Input<dynamic> itemsKeyValue,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The tenantId to which the watchlist item belongs to
  final pulumi.Input<String?>? tenantId,

  /// The last time the watchlist item was updated
  final pulumi.Input<String?>? updated,

  /// Describes a user that updated the watchlist item
  final pulumi.Input<WatchlistUserInfo?>? updatedBy,

  /// The watchlist alias
  required final pulumi.Input<String> watchlistAlias,

  /// The id (a Guid) of the watchlist item
  final pulumi.Input<String?>? watchlistItemId,

  /// The type of the watchlist item
  final pulumi.Input<String?>? watchlistItemType,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'createdBy':
          ?pulumi.Input.mapOptionalInputValue<
            WatchlistUserInfo,
            Map<String, dynamic>
          >(createdBy, (value) => value.toMap()),
      'entityMapping': ?entityMapping,
      'isDeleted': ?isDeleted,
      'itemsKeyValue': itemsKeyValue,
      'resourceGroupName': resourceGroupName,
      'tenantId': ?tenantId,
      'updated': ?updated,
      'updatedBy':
          ?pulumi.Input.mapOptionalInputValue<
            WatchlistUserInfo,
            Map<String, dynamic>
          >(updatedBy, (value) => value.toMap()),
      'watchlistAlias': watchlistAlias,
      'watchlistItemId': ?watchlistItemId,
      'watchlistItemType': ?watchlistItemType,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      createdBy: pulumi.decodeOptionalObjectInput(
        map['createdBy'],
        WatchlistUserInfo.fromMap,
      ),
      entityMapping: pulumi.decodeOptionalInput(
        map['entityMapping'],
        (value) => value,
      ),
      isDeleted: pulumi.decodeOptionalInput(
        map['isDeleted'],
        pulumi.decodeBool,
      ),
      itemsKeyValue: pulumi.decodeInput(map['itemsKeyValue'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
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
      watchlistAlias: pulumi.decodeInput(
        map['watchlistAlias'],
        pulumi.decodeString,
      ),
      watchlistItemId: pulumi.decodeOptionalInput(
        map['watchlistItemId'],
        pulumi.decodeString,
      ),
      watchlistItemType: pulumi.decodeOptionalInput(
        map['watchlistItemType'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
