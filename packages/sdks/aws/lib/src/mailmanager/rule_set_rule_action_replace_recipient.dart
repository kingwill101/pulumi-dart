// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleActionReplaceRecipient({
  /// Replacement envelope recipient addresses.
  final pulumi.Input<List<String>?>? replaceWiths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replaceWiths': ?replaceWiths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replaceWiths: pulumi.decodeOptionalInput(
        map['replaceWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
