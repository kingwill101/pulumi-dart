// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku change info of account.
class const SkuChangeInfoResponse({
  /// Gets the count of downgrades.
  final pulumi.Input<double?>? countOfDowngrades,

  /// Gets the count of upgrades after downgrades.
  final pulumi.Input<double?>? countOfUpgradesAfterDowngrades,

  /// Gets the last change date.
  final pulumi.Input<String?>? lastChangeDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countOfDowngrades': ?countOfDowngrades,
      'countOfUpgradesAfterDowngrades': ?countOfUpgradesAfterDowngrades,
      'lastChangeDate': ?lastChangeDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countOfDowngrades: pulumi.decodeOptionalInput(
        map['countOfDowngrades'],
        pulumi.decodeNumber,
      ),
      countOfUpgradesAfterDowngrades: pulumi.decodeOptionalInput(
        map['countOfUpgradesAfterDowngrades'],
        pulumi.decodeNumber,
      ),
      lastChangeDate: pulumi.decodeOptionalInput(
        map['lastChangeDate'],
        pulumi.decodeString,
      ),
    );
  }
}
