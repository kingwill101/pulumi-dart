// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_scanners_base_configuration.dart';

/// The Microsoft Defender for Container K8s VM host scanning configuration
class const DefenderForContainersGcpOfferingVmScanners({
  /// Configuration for VM scanning
  final pulumi.Input<VmScannersBaseConfiguration?>? configuration,

  /// Is VM scanning enabled
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            VmScannersBaseConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        VmScannersBaseConfiguration.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
