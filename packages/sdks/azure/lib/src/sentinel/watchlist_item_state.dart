// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WatchlistItem resources.
class const WatchlistItemState({
  /// The name in UUID format which should be used for this Sentinel Watchlist Item. Changing this forces a new Sentinel Watchlist Item to be created.
  final pulumi.Input<String?>? name,

  /// The key value pairs of the Sentinel Watchlist Item.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The ID of the Sentinel Watchlist that this Item resides in. Changing this forces a new Sentinel Watchlist Item to be created.
  final pulumi.Input<String?>? watchlistId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties': ?properties,
      'watchlistId': ?watchlistId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      watchlistId: pulumi.decodeOptionalInput(
        map['watchlistId'],
        pulumi.decodeString,
      ),
    );
  }
}
