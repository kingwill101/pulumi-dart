// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Ignition resources.
class const IgnitionState({
  /// Ignition configuration content (JSON)
  final pulumi.Input<String?>? content,

  /// Name for this ignition resource
  final pulumi.Input<String?>? name,

  /// Full path to the generated ignition file
  final pulumi.Input<String?>? path,

  /// Size of the file in bytes
  final pulumi.Input<double?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'name': ?name,
      'path': ?path,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
    );
  }
}
