// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_types.dart';
import 'uefi_settings.dart';

/// Specifies the security profile settings for the virtual machine or virtual machine scale set.
class const SecurityProfile({
  /// This property can be used by user in the request to enable or disable the Host Encryption for the virtual machine or virtual machine scale set. This will enable the encryption for all the disks including Resource/Temp disk at host itself.
  final pulumi.Input<bool?>? encryptionAtHost,

  /// Specifies the SecurityType of the virtual machine. It has to be set to any specified value to enable UefiSettings.
  final pulumi.Input<SecurityTypes?>? securityType,

  /// Specifies the security settings like secure boot and vTPM used while creating the virtual machine.
  final pulumi.Input<UefiSettings?>? uefiSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionAtHost': ?encryptionAtHost,
      'securityType':
          ?pulumi.Input.mapOptionalInputValue<SecurityTypes, String>(
            securityType,
            (value) => value.wireValue,
          ),
      'uefiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UefiSettings,
            Map<String, dynamic>
          >(uefiSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionAtHost: pulumi.decodeOptionalInput(
        map['encryptionAtHost'],
        pulumi.decodeBool,
      ),
      securityType: pulumi.decodeEnumOptionalInput(
        map['securityType'],
        SecurityTypes.fromValue,
      ),
      uefiSettings: pulumi.decodeOptionalObjectInput(
        map['uefiSettings'],
        UefiSettings.fromMap,
      ),
    );
  }
}
