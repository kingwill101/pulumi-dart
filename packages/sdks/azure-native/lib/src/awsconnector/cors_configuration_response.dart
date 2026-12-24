// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_rule_response.dart';

/// Definition of CorsConfiguration
class const CorsConfigurationResponse({
  /// A set of origins and methods (cross-origin access that you want to allow). You can add up to 100 rules to the configuration.
  final pulumi.Input<List<CorsRuleResponse>?>? corsRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<CorsRuleResponse>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<CorsRuleResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corsRules: pulumi.decodeOptionalInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(value, CorsRuleResponse.fromMap),
      ),
    );
  }
}
