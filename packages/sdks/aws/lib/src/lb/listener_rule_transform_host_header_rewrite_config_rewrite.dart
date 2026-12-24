// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerRuleTransformHostHeaderRewriteConfigRewrite({
  /// Regular expression to match in the input string. Length constraints: Between 1 and 1024 characters.
  required final pulumi.Input<String> regex,

  /// Replacement string to use when rewriting the matched input. Capture groups in the regular expression (for example, `$1` and `$2`) can be specified. Length constraints: Between 0 and 1024 characters.
  required final pulumi.Input<String> replace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regex': regex, 'replace': replace};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regex: pulumi.decodeInput(map['regex'], pulumi.decodeString),
      replace: pulumi.decodeInput(map['replace'], pulumi.decodeString),
    );
  }
}
