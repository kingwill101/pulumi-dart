// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'obb_file.dart';
import 'regular_file.dart';

/// A single device file description.
class const DeviceFile({
  /// A reference to an opaque binary blob file.
  final pulumi.Input<ObbFile?>? obbFile,

  /// A reference to a regular file.
  final pulumi.Input<RegularFile?>? regularFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'obbFile':
          ?pulumi.Input.mapOptionalInputValue<ObbFile, Map<String, dynamic>>(
            obbFile,
            (value) => value.toMap(),
          ),
      'regularFile':
          ?pulumi.Input.mapOptionalInputValue<
            RegularFile,
            Map<String, dynamic>
          >(regularFile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      obbFile: pulumi.decodeOptionalObjectInput(
        map['obbFile'],
        ObbFile.fromMap,
      ),
      regularFile: pulumi.decodeOptionalObjectInput(
        map['regularFile'],
        RegularFile.fromMap,
      ),
    );
  }
}
