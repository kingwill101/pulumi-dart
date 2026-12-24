// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the archive package source.
class const ArchivePackageSourceProperties({
  /// The type of package source for a archive.
  final pulumi.Input<dynamic>? type,

  /// The external repository url.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type, 'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
