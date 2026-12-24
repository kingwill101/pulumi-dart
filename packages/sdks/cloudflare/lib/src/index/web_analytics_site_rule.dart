// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAnalyticsSiteRule({
  final pulumi.Input<String?>? created,

  /// The hostname the rule will be applied to.
  final pulumi.Input<String?>? host,

  /// The Web Analytics rule identifier.
  final pulumi.Input<String?>? id,

  /// Whether the rule includes or excludes traffic from being measured.
  final pulumi.Input<bool?>? inclusive,

  /// Whether the rule is paused or not.
  final pulumi.Input<bool?>? isPaused,

  /// The paths the rule will be applied to.
  final pulumi.Input<List<String>?>? paths,
  final pulumi.Input<double?>? priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'host': ?host,
      'id': ?id,
      'inclusive': ?inclusive,
      'isPaused': ?isPaused,
      'paths': ?paths,
      'priority': ?priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      inclusive: pulumi.decodeOptionalInput(
        map['inclusive'],
        pulumi.decodeBool,
      ),
      isPaused: pulumi.decodeOptionalInput(map['isPaused'], pulumi.decodeBool),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
    );
  }
}
