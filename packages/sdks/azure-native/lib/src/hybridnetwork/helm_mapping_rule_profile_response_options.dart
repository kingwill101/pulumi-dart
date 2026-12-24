// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'helm_install_options_response.dart';
import 'helm_upgrade_options_response.dart';

/// The helm deployment options
class const HelmMappingRuleProfileResponseOptions({
  /// The helm deployment install options
  final pulumi.Input<HelmInstallOptionsResponse?>? installOptions,

  /// The helm deployment upgrade options
  final pulumi.Input<HelmUpgradeOptionsResponse?>? upgradeOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'installOptions':
          ?pulumi.Input.mapOptionalInputValue<
            HelmInstallOptionsResponse,
            Map<String, dynamic>
          >(installOptions, (value) => value.toMap()),
      'upgradeOptions':
          ?pulumi.Input.mapOptionalInputValue<
            HelmUpgradeOptionsResponse,
            Map<String, dynamic>
          >(upgradeOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installOptions: pulumi.decodeOptionalObjectInput(
        map['installOptions'],
        HelmInstallOptionsResponse.fromMap,
      ),
      upgradeOptions: pulumi.decodeOptionalObjectInput(
        map['upgradeOptions'],
        HelmUpgradeOptionsResponse.fromMap,
      ),
    );
  }
}
