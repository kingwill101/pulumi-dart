// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The information of a highlighted file that user should pay attention to.
class HighlightedFileResponse {
  /// The path of the highlighted file.
  final pulumi.Input<String> path;

  /// The name of sections to highlight.
  final pulumi.Input<List<String>?>? sections;

  /// A flag to save whether this file is viewed by user.
  final pulumi.Input<bool?>? visited;

  /// Creates a new [HighlightedFileResponse].
  /// [path] The path of the highlighted file.
  /// [sections] The name of sections to highlight.
  /// [visited] A flag to save whether this file is viewed by user.
  new({required this.path, this.sections, pulumi.Input<bool?>? visited})
    : visited = visited ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'sections': ?sections,
      'visited': ?visited,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      sections: pulumi.decodeOptionalInput(
        map['sections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      visited: pulumi.decodeOptionalInput(map['visited'], pulumi.decodeBool),
    );
  }
}
