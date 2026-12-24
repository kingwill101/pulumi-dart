// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'smb_setting.dart';

/// Protocol settings for file service
class const ProtocolSettings({
  /// Setting for SMB protocol
  final pulumi.Input<SmbSetting?>? smb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'smb':
          ?pulumi.Input.mapOptionalInputValue<SmbSetting, Map<String, dynamic>>(
            smb,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      smb: pulumi.decodeOptionalObjectInput(map['smb'], SmbSetting.fromMap),
    );
  }
}
