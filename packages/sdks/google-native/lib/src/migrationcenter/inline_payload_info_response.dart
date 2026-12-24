// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'payload_file_response.dart';

/// A resource that represents the inline import job payload.
class const InlinePayloadInfoResponse({
  /// The import job format.
  required final pulumi.Input<String> format,

  /// List of payload files.
  required final pulumi.Input<List<PayloadFileResponse>> payload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': format,
      'payload':
          pulumi.Input.mapInputValue<
            List<PayloadFileResponse>,
            List<Map<String, dynamic>>
          >(
            payload,
            (value) =>
                pulumi.Input.encodeList<
                  PayloadFileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      payload: pulumi.decodeInput(
        map['payload'],
        (value) => pulumi.decodeObjectList(value, PayloadFileResponse.fromMap),
      ),
    );
  }
}
