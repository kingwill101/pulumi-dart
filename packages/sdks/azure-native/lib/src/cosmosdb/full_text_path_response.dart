// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the full text path specification.
class const FullTextPathResponse({
  /// The language of the full text field in the document.
  final pulumi.Input<String?>? language,

  /// The path to the full text field in the document.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'language': ?language, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
