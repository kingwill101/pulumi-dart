// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcspayload_info_format.dart';

/// A resource that represents a payload hosted on Google Cloud Storage.
class const GCSPayloadInfo({
  /// The import job format.
  final pulumi.Input<GCSPayloadInfoFormat?>? format,

  /// The payload path in Google Cloud Storage.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format':
          ?pulumi.Input.mapOptionalInputValue<GCSPayloadInfoFormat, String>(
            format,
            (value) => value.wireValue,
          ),
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeEnumOptionalInput(
        map['format'],
        GCSPayloadInfoFormat.fromValue,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
