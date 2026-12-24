// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_instance_properties_security_profile_uefi_settings_response.dart';

/// SecurityProfile - Specifies the security settings for the virtual machine instance.
class VirtualMachineInstancePropertiesSecurityProfileResponse {
  /// Enable TPM flag
  final pulumi.Input<bool?>? enableTPM;

  /// Specifies the SecurityType of the virtual machine. EnableTPM and SecureBootEnabled must be set to true for SecurityType to function.
  final pulumi.Input<String?>? securityType;

  /// Uefi settings of the virtual machine instance
  final pulumi.Input<
    VirtualMachineInstancePropertiesSecurityProfileUefiSettingsResponse?
  >?
  uefiSettings;

  /// Creates a new [VirtualMachineInstancePropertiesSecurityProfileResponse].
  /// [enableTPM] Enable TPM flag
  /// [securityType] Specifies the SecurityType of the virtual machine. EnableTPM and SecureBootEnabled must be set to true for SecurityType to function.
  /// [uefiSettings] Uefi settings of the virtual machine instance
  new({pulumi.Input<bool?>? enableTPM, this.securityType, this.uefiSettings})
    : enableTPM = enableTPM ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableTPM': ?enableTPM,
      'securityType': ?securityType,
      'uefiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstancePropertiesSecurityProfileUefiSettingsResponse,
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
      securityType: pulumi.decodeOptionalInput(
        map['securityType'],
        pulumi.decodeString,
      ),
      uefiSettings: pulumi.decodeOptionalObjectInput(
        map['uefiSettings'],
        VirtualMachineInstancePropertiesSecurityProfileUefiSettingsResponse
            .fromMap,
      ),
    );
  }
}
