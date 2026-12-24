// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'obb_file_response.dart';
import 'regular_file_response.dart';

/// A single device file description.
class const DeviceFileResponse({
  /// A reference to an opaque binary blob file.
  required final pulumi.Input<ObbFileResponse> obbFile,

  /// A reference to a regular file.
  required final pulumi.Input<RegularFileResponse> regularFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'obbFile':
          pulumi.Input.mapInputValue<ObbFileResponse, Map<String, dynamic>>(
            obbFile,
            (value) => value.toMap(),
          ),
      'regularFile':
          pulumi.Input.mapInputValue<RegularFileResponse, Map<String, dynamic>>(
            regularFile,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      obbFile: pulumi.decodeObjectInput(
        map['obbFile'],
        ObbFileResponse.fromMap,
      ),
      regularFile: pulumi.decodeObjectInput(
        map['regularFile'],
        RegularFileResponse.fromMap,
      ),
    );
  }
}
