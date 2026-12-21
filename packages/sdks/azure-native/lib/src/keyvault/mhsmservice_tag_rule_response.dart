// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A rule governing the accessibility of a managed hsm pool from a specific service tags.
class MHSMServiceTagRuleResponse {
  /// Name of the service tag.
  final pulumi.Input<String> tag;

  /// Creates a new [MHSMServiceTagRuleResponse].
  /// [tag] Name of the service tag.
  const MHSMServiceTagRuleResponse({
    required this.tag,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tag': tag,
    };
  }

  factory MHSMServiceTagRuleResponse.fromMap(Map<String, dynamic> map) {
    return MHSMServiceTagRuleResponse(
      tag: pulumi.Input.fromValue(map['tag'] as String),
    );
  }
}
