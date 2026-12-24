// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConfigurationDataCaptureConfigCaptureContentTypeHeader({
  /// CSV content type headers to capture. One of `csvContentTypes` or `jsonContentTypes` is required.
  final pulumi.Input<List<String>?>? csvContentTypes,

  /// The JSON content type headers to capture. One of `jsonContentTypes` or `csvContentTypes` is required.
  final pulumi.Input<List<String>?>? jsonContentTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csvContentTypes': ?csvContentTypes,
      'jsonContentTypes': ?jsonContentTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csvContentTypes: pulumi.decodeOptionalInput(
        map['csvContentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jsonContentTypes: pulumi.decodeOptionalInput(
        map['jsonContentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
