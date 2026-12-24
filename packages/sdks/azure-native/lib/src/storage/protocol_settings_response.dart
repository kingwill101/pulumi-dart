// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'smb_setting_response.dart';

/// Protocol settings for file service
class const ProtocolSettingsResponse({
  /// Setting for SMB protocol
  final pulumi.Input<SmbSettingResponse?>? smb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'smb':
          ?pulumi.Input.mapOptionalInputValue<
            SmbSettingResponse,
            Map<String, dynamic>
          >(smb, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      smb: pulumi.decodeOptionalObjectInput(
        map['smb'],
        SmbSettingResponse.fromMap,
      ),
    );
  }
}
