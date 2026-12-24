// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A custom pattern is used for defining custom HTTP verb.
class const CustomHttpPatternResponse({
  /// The name of this custom HTTP verb.
  required final pulumi.Input<String> kind,

  /// The path matched by this custom verb.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': kind, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
