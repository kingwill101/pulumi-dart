// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerRuleTransformHostHeaderRewriteConfigRewrite({
  /// Regular expression to match in the input string.
  required final pulumi.Input<String> regex,

  /// Replacement string to use when rewriting the matched input.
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
