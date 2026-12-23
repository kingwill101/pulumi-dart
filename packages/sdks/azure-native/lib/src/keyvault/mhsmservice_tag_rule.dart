// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A rule governing the accessibility of a managed hsm pool from a specific service tags.
class MHSMServiceTagRule {
  /// Name of the service tag.
  final pulumi.Input<String> tag;

  /// Creates a new [MHSMServiceTagRule].
  /// [tag] Name of the service tag.
  const MHSMServiceTagRule({
    required this.tag,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tag': tag,
    };
  }

  factory MHSMServiceTagRule.fromMap(Map<String, dynamic> map) {
    return MHSMServiceTagRule(
      tag: pulumi.Input.fromValue(map['tag'] as String),
    );
  }
}
