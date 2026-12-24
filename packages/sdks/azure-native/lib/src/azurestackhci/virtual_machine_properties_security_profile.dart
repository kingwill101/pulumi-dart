// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_uefi_settings.dart';

/// SecurityProfile - Specifies the security settings for the virtual machine.
class VirtualMachinePropertiesSecurityProfile {
  final pulumi.Input<bool?>? enableTPM;
  final pulumi.Input<VirtualMachinePropertiesUefiSettings?>? uefiSettings;

  /// Creates a new [VirtualMachinePropertiesSecurityProfile].
  /// [enableTPM] Optional.
  /// [uefiSettings] Optional.
  new({pulumi.Input<bool?>? enableTPM, this.uefiSettings})
    : enableTPM = enableTPM ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableTPM': ?enableTPM,
      'uefiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesUefiSettings,
            Map<String, dynamic>
          >(uefiSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableTPM: pulumi.decodeOptionalInput(
        map['enableTPM'],
        pulumi.decodeBool,
      ),
      uefiSettings: pulumi.decodeOptionalObjectInput(
        map['uefiSettings'],
        VirtualMachinePropertiesUefiSettings.fromMap,
      ),
    );
  }
}
