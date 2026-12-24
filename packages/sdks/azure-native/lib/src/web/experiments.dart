// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ramp_up_rule.dart';

/// Routing rules in production experiments.
class const Experiments({
  /// List of ramp-up rules.
  final pulumi.Input<List<RampUpRule>?>? rampUpRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rampUpRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RampUpRule>,
            List<Map<String, dynamic>>
          >(
            rampUpRules,
            (value) =>
                pulumi.Input.encodeList<RampUpRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rampUpRules: pulumi.decodeOptionalInput(
        map['rampUpRules'],
        (value) => pulumi.decodeObjectList(value, RampUpRule.fromMap),
      ),
    );
  }
}
