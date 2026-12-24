// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_data_protection_config_data_protection_field.dart';

class const WebAclDataProtectionConfigDataProtection({
  /// Protection behavior to apply to the field. Valid values are `SUBSTITUTION` or `HASH`.
  required final pulumi.Input<String> action,

  /// Boolean to specify whether to also exclude any rate-based rule details from the data protection you have enabled for a given field.
  final pulumi.Input<bool?>? excludeRateBasedDetails,

  /// Boolean to specify whether to also exclude any rule match details from the data protection you have enabled for a given field. AWS WAF logs these details for non-terminating matching rules and for the terminating matching rule.
  final pulumi.Input<bool?>? excludeRuleMatchDetails,

  /// Field type and optional keys to apply the protection behavior to. See `field` block below for details.
  required final pulumi.Input<WebAclDataProtectionConfigDataProtectionField>
  field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'excludeRateBasedDetails': ?excludeRateBasedDetails,
      'excludeRuleMatchDetails': ?excludeRuleMatchDetails,
      'field':
          pulumi.Input.mapInputValue<
            WebAclDataProtectionConfigDataProtectionField,
            Map<String, dynamic>
          >(field, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      excludeRateBasedDetails: pulumi.decodeOptionalInput(
        map['excludeRateBasedDetails'],
        pulumi.decodeBool,
      ),
      excludeRuleMatchDetails: pulumi.decodeOptionalInput(
        map['excludeRuleMatchDetails'],
        pulumi.decodeBool,
      ),
      field: pulumi.decodeObjectInput(
        map['field'],
        WebAclDataProtectionConfigDataProtectionField.fromMap,
      ),
    );
  }
}
