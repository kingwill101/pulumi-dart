// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_param_spec_entry_validation_rule_double_range.dart';
import 'enterprise_crm_eventbus_proto_param_spec_entry_validation_rule_int_range.dart';
import 'enterprise_crm_eventbus_proto_param_spec_entry_validation_rule_string_regex.dart';

class const EnterpriseCrmEventbusProtoParamSpecEntryValidationRule({
  final pulumi.Input<
    EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleDoubleRange?
  >?
  doubleRange,
  final pulumi.Input<
    EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleIntRange?
  >?
  intRange,
  final pulumi.Input<
    EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleStringRegex?
  >?
  stringRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doubleRange':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleDoubleRange,
            Map<String, dynamic>
          >(doubleRange, (value) => value.toMap()),
      'intRange':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleIntRange,
            Map<String, dynamic>
          >(intRange, (value) => value.toMap()),
      'stringRegex':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleStringRegex,
            Map<String, dynamic>
          >(stringRegex, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doubleRange: pulumi.decodeOptionalObjectInput(
        map['doubleRange'],
        EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleDoubleRange
            .fromMap,
      ),
      intRange: pulumi.decodeOptionalObjectInput(
        map['intRange'],
        EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleIntRange.fromMap,
      ),
      stringRegex: pulumi.decodeOptionalObjectInput(
        map['stringRegex'],
        EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleStringRegex
            .fromMap,
      ),
    );
  }
}
