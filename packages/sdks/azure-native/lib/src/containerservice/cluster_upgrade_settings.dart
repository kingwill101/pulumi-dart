// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upgrade_override_settings.dart';

/// Settings for upgrading a cluster.
class const ClusterUpgradeSettings({
  /// Settings for overrides.
  final pulumi.Input<UpgradeOverrideSettings?>? overrideSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'overrideSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeOverrideSettings,
            Map<String, dynamic>
          >(overrideSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      overrideSettings: pulumi.decodeOptionalObjectInput(
        map['overrideSettings'],
        UpgradeOverrideSettings.fromMap,
      ),
    );
  }
}
