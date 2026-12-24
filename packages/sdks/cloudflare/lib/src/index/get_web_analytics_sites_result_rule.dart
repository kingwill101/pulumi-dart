// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWebAnalyticsSitesResultRule({
  required final pulumi.Input<String> created,

  /// The hostname the rule will be applied to.
  required final pulumi.Input<String> host,

  /// The Web Analytics rule identifier.
  required final pulumi.Input<String> id,

  /// Whether the rule includes or excludes traffic from being measured.
  required final pulumi.Input<bool> inclusive,

  /// Whether the rule is paused or not.
  required final pulumi.Input<bool> isPaused,

  /// The paths the rule will be applied to.
  required final pulumi.Input<List<String>> paths,
  required final pulumi.Input<double> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'host': host,
      'id': id,
      'inclusive': inclusive,
      'isPaused': isPaused,
      'paths': paths,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      inclusive: pulumi.decodeInput(map['inclusive'], pulumi.decodeBool),
      isPaused: pulumi.decodeInput(map['isPaused'], pulumi.decodeBool),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeNumber),
    );
  }
}
