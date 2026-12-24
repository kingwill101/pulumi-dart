// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WatchlistWatchlistUserPreferences({
  /// Optional. Whether the watchlist is pinned on the dashboard.
  final pulumi.Input<bool?>? pinned,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pinned': ?pinned};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pinned: pulumi.decodeOptionalInput(map['pinned'], pulumi.decodeBool),
    );
  }
}
