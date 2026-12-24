// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateways_result_spend_limits_rule.dart';

class const GetAiGatewaysResultSpendLimits({
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<List<GetAiGatewaysResultSpendLimitsRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'rules':
          pulumi.Input.mapInputValue<
            List<GetAiGatewaysResultSpendLimitsRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiGatewaysResultSpendLimitsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiGatewaysResultSpendLimitsRule.fromMap,
        ),
      ),
    );
  }
}
