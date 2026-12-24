// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WatchlistEntityCount({
  /// (Output)
  /// Output only. Count of asset type entities in the watchlist.
  final pulumi.Input<int?>? asset,

  /// (Output)
  /// Output only. Count of user type entities in the watchlist.
  final pulumi.Input<int?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'asset': ?asset, 'user': ?user};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asset: pulumi.decodeOptionalInput(map['asset'], pulumi.decodeInt),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeInt),
    );
  }
}
