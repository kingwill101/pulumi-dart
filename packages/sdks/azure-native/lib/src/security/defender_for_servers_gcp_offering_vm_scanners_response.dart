// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_scanners_base_configuration_response.dart';

/// The Microsoft Defender for Server VM scanning configuration
class const DefenderForServersGcpOfferingVmScannersResponse({
  /// Configuration for VM scanning
  final pulumi.Input<VmScannersBaseConfigurationResponse?>? configuration,

  /// Is VM scanning enabled
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            VmScannersBaseConfigurationResponse,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        VmScannersBaseConfigurationResponse.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
