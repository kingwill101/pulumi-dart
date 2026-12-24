// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uefi_settings_response.dart';

/// Specifies the Security profile settings for the virtual machine.
class const SecurityProfileResponse({
  /// Specifies the security settings like secure boot used while creating the virtual machine.
  final pulumi.Input<UefiSettingsResponse?>? uefiSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uefiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UefiSettingsResponse,
            Map<String, dynamic>
          >(uefiSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uefiSettings: pulumi.decodeOptionalObjectInput(
        map['uefiSettings'],
        UefiSettingsResponse.fromMap,
      ),
    );
  }
}
