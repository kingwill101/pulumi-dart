// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'helm_install_options.dart';
import 'helm_upgrade_options.dart';

/// The helm deployment options
class const HelmMappingRuleProfileOptions({
  /// The helm deployment install options
  final pulumi.Input<HelmInstallOptions?>? installOptions,

  /// The helm deployment upgrade options
  final pulumi.Input<HelmUpgradeOptions?>? upgradeOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'installOptions':
          ?pulumi.Input.mapOptionalInputValue<
            HelmInstallOptions,
            Map<String, dynamic>
          >(installOptions, (value) => value.toMap()),
      'upgradeOptions':
          ?pulumi.Input.mapOptionalInputValue<
            HelmUpgradeOptions,
            Map<String, dynamic>
          >(upgradeOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installOptions: pulumi.decodeOptionalObjectInput(
        map['installOptions'],
        HelmInstallOptions.fromMap,
      ),
      upgradeOptions: pulumi.decodeOptionalObjectInput(
        map['upgradeOptions'],
        HelmUpgradeOptions.fromMap,
      ),
    );
  }
}
