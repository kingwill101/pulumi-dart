// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_rule_hidden_property_paths_response.dart';

class const LoggingRuleResponse({
  /// The action.
  required final pulumi.Input<String> action,

  /// The detail level.
  required final pulumi.Input<String> detailLevel,

  /// The direction.
  required final pulumi.Input<String> direction,

  /// The hidden property paths.
  final pulumi.Input<LoggingRuleHiddenPropertyPathsResponse?>?
  hiddenPropertyPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'detailLevel': detailLevel,
      'direction': direction,
      'hiddenPropertyPaths':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingRuleHiddenPropertyPathsResponse,
            Map<String, dynamic>
          >(hiddenPropertyPaths, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      detailLevel: pulumi.decodeInput(map['detailLevel'], pulumi.decodeString),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      hiddenPropertyPaths: pulumi.decodeOptionalObjectInput(
        map['hiddenPropertyPaths'],
        LoggingRuleHiddenPropertyPathsResponse.fromMap,
      ),
    );
  }
}
