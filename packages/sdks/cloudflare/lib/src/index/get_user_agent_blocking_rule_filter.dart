// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserAgentBlockingRuleFilter({
  /// A string to search for in the description of existing rules.
  final pulumi.Input<String?>? description,

  /// When true, indicates that the rule is currently paused.
  final pulumi.Input<bool?>? paused,

  /// A string to search for in the user agent values of existing rules.
  final pulumi.Input<String?>? userAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'paused': ?paused,
      'userAgent': ?userAgent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      userAgent: pulumi.decodeOptionalInput(
        map['userAgent'],
        pulumi.decodeString,
      ),
    );
  }
}
