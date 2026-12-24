// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'match_attributes.dart';

/// Definition of RuleDefinition
class const RuleDefinition({
  /// Property actions
  final pulumi.Input<List<String>?>? actions,

  /// Property matchAttributes
  final pulumi.Input<MatchAttributes?>? matchAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'matchAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            MatchAttributes,
            Map<String, dynamic>
          >(matchAttributes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchAttributes: pulumi.decodeOptionalObjectInput(
        map['matchAttributes'],
        MatchAttributes.fromMap,
      ),
    );
  }
}
