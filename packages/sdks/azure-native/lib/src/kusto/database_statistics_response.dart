// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A class that contains database statistics information.
class const DatabaseStatisticsResponse({
  /// The database size - the total size of compressed data and index in bytes.
  final pulumi.Input<double?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
    );
  }
}
