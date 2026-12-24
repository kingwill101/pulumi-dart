// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_upgrade_settings_blue_green_settings.dart';

class const NodePoolUpgradeSettings({
  /// The settings to adjust [blue green upgrades](https://cloud.google.com/kubernetes-engine/docs/concepts/node-pool-upgrade-strategies#blue-green-upgrade-strategy).
  /// Structure is documented below
  final pulumi.Input<NodePoolUpgradeSettingsBlueGreenSettings?>?
  blueGreenSettings,

  /// The number of additional nodes that can be added to the node pool during
  /// an upgrade. Increasing `maxSurge` raises the number of nodes that can be upgraded simultaneously.
  /// Can be set to 0 or greater.
  final pulumi.Input<int?>? maxSurge,

  /// The number of nodes that can be simultaneously unavailable during
  /// an upgrade. Increasing `maxUnavailable` raises the number of nodes that can be upgraded in
  /// parallel. Can be set to 0 or greater.
  ///
  /// `maxSurge` and `maxUnavailable` must not be negative and at least one of them must be greater than zero.
  final pulumi.Input<int?>? maxUnavailable,

  /// The upgrade strategy to be used for upgrading the nodes. Strategy can only be one of BLUE_GREEN, SURGE, or SHORT_LIVED.
  final pulumi.Input<String?>? strategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueGreenSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolUpgradeSettingsBlueGreenSettings,
            Map<String, dynamic>
          >(blueGreenSettings, (value) => value.toMap()),
      'maxSurge': ?maxSurge,
      'maxUnavailable': ?maxUnavailable,
      'strategy': ?strategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueGreenSettings: pulumi.decodeOptionalObjectInput(
        map['blueGreenSettings'],
        NodePoolUpgradeSettingsBlueGreenSettings.fromMap,
      ),
      maxSurge: pulumi.decodeOptionalInput(map['maxSurge'], pulumi.decodeInt),
      maxUnavailable: pulumi.decodeOptionalInput(
        map['maxUnavailable'],
        pulumi.decodeInt,
      ),
      strategy: pulumi.decodeOptionalInput(
        map['strategy'],
        pulumi.decodeString,
      ),
    );
  }
}
