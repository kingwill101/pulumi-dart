// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inline_payload_info_format.dart';
import 'payload_file.dart';

/// A resource that represents the inline import job payload.
class const InlinePayloadInfo({
  /// The import job format.
  final pulumi.Input<InlinePayloadInfoFormat?>? format,

  /// List of payload files.
  final pulumi.Input<List<PayloadFile>?>? payload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format':
          ?pulumi.Input.mapOptionalInputValue<InlinePayloadInfoFormat, String>(
            format,
            (value) => value.wireValue,
          ),
      'payload':
          ?pulumi.Input.mapOptionalInputValue<
            List<PayloadFile>,
            List<Map<String, dynamic>>
          >(
            payload,
            (value) =>
                pulumi.Input.encodeList<PayloadFile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeEnumOptionalInput(
        map['format'],
        InlinePayloadInfoFormat.fromValue,
      ),
      payload: pulumi.decodeOptionalInput(
        map['payload'],
        (value) => pulumi.decodeObjectList(value, PayloadFile.fromMap),
      ),
    );
  }
}
