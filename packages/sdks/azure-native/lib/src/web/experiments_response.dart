// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ramp_up_rule_response.dart';

/// Routing rules in production experiments.
class const ExperimentsResponse({
  /// List of ramp-up rules.
  final pulumi.Input<List<RampUpRuleResponse>?>? rampUpRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rampUpRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RampUpRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rampUpRules,
            (value) =>
                pulumi.Input.encodeList<
                  RampUpRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rampUpRules: pulumi.decodeOptionalInput(
        map['rampUpRules'],
        (value) => pulumi.decodeObjectList(value, RampUpRuleResponse.fromMap),
      ),
    );
  }
}
