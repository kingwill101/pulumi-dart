// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleCaptchaConfigImmunityTimeProperty({
  /// Amount of time, in seconds, that a CAPTCHA or challenge timestamp is considered valid by AWS WAF. The default setting is 300.
  final pulumi.Input<int?>? immunityTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'immunityTime': ?immunityTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immunityTime: pulumi.decodeOptionalInput(
        map['immunityTime'],
        pulumi.decodeInt,
      ),
    );
  }
}
