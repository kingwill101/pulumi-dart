// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_captcha_config_immunity_time_property.dart';

class const RuleGroupRuleCaptchaConfig({
  /// Custom immunity time. See Immunity Time Property below for details.
  final pulumi.Input<RuleGroupRuleCaptchaConfigImmunityTimeProperty?>?
  immunityTimeProperty,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'immunityTimeProperty':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleCaptchaConfigImmunityTimeProperty,
            Map<String, dynamic>
          >(immunityTimeProperty, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immunityTimeProperty: pulumi.decodeOptionalObjectInput(
        map['immunityTimeProperty'],
        RuleGroupRuleCaptchaConfigImmunityTimeProperty.fromMap,
      ),
    );
  }
}
