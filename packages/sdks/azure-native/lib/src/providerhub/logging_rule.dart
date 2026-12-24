// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_rule_hidden_property_paths.dart';

class const LoggingRule({
  /// The action.
  required final pulumi.Input<String> action,

  /// The detail level.
  required final pulumi.Input<dynamic> detailLevel,

  /// The direction.
  required final pulumi.Input<dynamic> direction,

  /// The hidden property paths.
  final pulumi.Input<LoggingRuleHiddenPropertyPaths?>? hiddenPropertyPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'detailLevel': detailLevel,
      'direction': direction,
      'hiddenPropertyPaths':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingRuleHiddenPropertyPaths,
            Map<String, dynamic>
          >(hiddenPropertyPaths, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      detailLevel: pulumi.decodeInput(map['detailLevel'], (value) => value),
      direction: pulumi.decodeInput(map['direction'], (value) => value),
      hiddenPropertyPaths: pulumi.decodeOptionalObjectInput(
        map['hiddenPropertyPaths'],
        LoggingRuleHiddenPropertyPaths.fromMap,
      ),
    );
  }
}
