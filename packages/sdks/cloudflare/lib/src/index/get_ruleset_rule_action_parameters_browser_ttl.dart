// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersBrowserTtl({
  /// The browser TTL (in seconds) if you choose the "overrideOrigin" mode.
  required final pulumi.Input<int> default_,

  /// The browser TTL mode.
  /// Available values: "respect*origin", "bypass*by*default", "override*origin", "bypass".
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'default': default_, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeInput(map['default'], pulumi.decodeInt),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
