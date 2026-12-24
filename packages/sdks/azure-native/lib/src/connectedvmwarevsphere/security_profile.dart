// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uefi_settings.dart';

/// Specifies the Security profile settings for the virtual machine.
class const SecurityProfile({
  /// Specifies the security settings like secure boot used while creating the virtual machine.
  final pulumi.Input<UefiSettings?>? uefiSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uefiSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UefiSettings,
            Map<String, dynamic>
          >(uefiSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uefiSettings: pulumi.decodeOptionalObjectInput(
        map['uefiSettings'],
        UefiSettings.fromMap,
      ),
    );
  }
}
