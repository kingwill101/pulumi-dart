// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_param_spec_entry_validation_rule_double_range_response.dart';
import 'enterprise_crm_eventbus_proto_param_spec_entry_validation_rule_int_range_response.dart';
import 'enterprise_crm_eventbus_proto_param_spec_entry_validation_rule_string_regex_response.dart';

class const EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleResponse({
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleDoubleRangeResponse
  >
  doubleRange,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleIntRangeResponse
  >
  intRange,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleStringRegexResponse
  >
  stringRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doubleRange':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleDoubleRangeResponse,
            Map<String, dynamic>
          >(doubleRange, (value) => value.toMap()),
      'intRange':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleIntRangeResponse,
            Map<String, dynamic>
          >(intRange, (value) => value.toMap()),
      'stringRegex':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleStringRegexResponse,
            Map<String, dynamic>
          >(stringRegex, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doubleRange: pulumi.decodeObjectInput(
        map['doubleRange'],
        EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleDoubleRangeResponse
            .fromMap,
      ),
      intRange: pulumi.decodeObjectInput(
        map['intRange'],
        EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleIntRangeResponse
            .fromMap,
      ),
      stringRegex: pulumi.decodeObjectInput(
        map['stringRegex'],
        EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleStringRegexResponse
            .fromMap,
      ),
    );
  }
}
