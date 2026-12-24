// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_watchlist_item_args_doc}
/// Arguments for getWatchlistItem.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_watchlist_item_args_doc}
class const GetWatchlistItemArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The watchlist alias
  required final pulumi.Input<String> watchlistAlias,

  /// The watchlist item id (GUID)
  required final pulumi.Input<String> watchlistItemId,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'watchlistAlias': watchlistAlias,
      'watchlistItemId': watchlistItemId,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      watchlistAlias: pulumi.decodeInput(
        map['watchlistAlias'],
        pulumi.decodeString,
      ),
      watchlistItemId: pulumi.decodeInput(
        map['watchlistItemId'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
