// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_spend_limits_rule.dart';

class const AiGatewaySpendLimits({
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<List<AiGatewaySpendLimitsRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiGatewaySpendLimitsRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AiGatewaySpendLimitsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, AiGatewaySpendLimitsRule.fromMap),
      ),
    );
  }
}
