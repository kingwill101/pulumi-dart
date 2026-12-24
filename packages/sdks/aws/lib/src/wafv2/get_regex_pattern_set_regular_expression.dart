// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegexPatternSetRegularExpression({
  /// String representing the regular expression, see the AWS WAF [documentation](https://docs.aws.amazon.com/waf/latest/developerguide/waf-regex-pattern-set-creating.html) for more information.
  required final pulumi.Input<String> regexString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regexString': regexString};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regexString: pulumi.decodeInput(map['regexString'], pulumi.decodeString),
    );
  }
}
