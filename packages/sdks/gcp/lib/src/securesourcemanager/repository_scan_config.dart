// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_scan_config_secret_scan_config.dart';

class const RepositoryScanConfig({
  /// Configuration for secret scanning.
  /// Structure is documented below.
  final pulumi.Input<RepositoryScanConfigSecretScanConfig?>? secretScanConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretScanConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryScanConfigSecretScanConfig,
            Map<String, dynamic>
          >(secretScanConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretScanConfig: pulumi.decodeOptionalObjectInput(
        map['secretScanConfig'],
        RepositoryScanConfigSecretScanConfig.fromMap,
      ),
    );
  }
}
