// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_upgrades_upgrade.dart';

/// Result data returned by getUpgrades.
class const GetUpgradesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The resource name of the private cloud Upgrade.
  final String? name,
  final String? parent,

  /// A list of VMware Engine upgrades. Contains one element if 'name' is specified in the arguments, otherwise all upgrades for the private cloud.
  final List<GetUpgradesUpgrade>? upgrades,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'parent': ?parent,
      'upgrades': ?switch (upgrades) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUpgradesUpgrade, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      upgrades: pulumi.decodeOptional(
        map['upgrades'],
        (value) => pulumi.decodeObjectList(value, GetUpgradesUpgrade.fromMap),
      ),
    );
  }
}
