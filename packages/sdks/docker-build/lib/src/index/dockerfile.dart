// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Dockerfile({
  /// Raw Dockerfile contents.
  ///
  /// Conflicts with `location`.
  ///
  /// Equivalent to invoking Docker with `-f -`.
  final pulumi.Input<String?>? inline,

  /// Location of the Dockerfile to use.
  ///
  /// Can be a relative or absolute path to a local file, or a remote URL.
  ///
  /// Defaults to `${context.location}/Dockerfile` if context is on-disk.
  ///
  /// Conflicts with `inline`.
  final pulumi.Input<String?>? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inline': ?inline, 'location': ?location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inline: pulumi.decodeOptionalInput(map['inline'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
    );
  }
}
