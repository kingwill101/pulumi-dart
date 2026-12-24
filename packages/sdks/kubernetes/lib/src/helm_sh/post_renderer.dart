// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification defining the post-renderer to use.
class const PostRenderer({
  /// Arguments to pass to the post-renderer command.
  final pulumi.Input<List<String>?>? args,

  /// Path to an executable to be used for post rendering.
  required final pulumi.Input<String> command,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'args': ?args, 'command': command};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      command: pulumi.decodeInput(map['command'], pulumi.decodeString),
    );
  }
}
