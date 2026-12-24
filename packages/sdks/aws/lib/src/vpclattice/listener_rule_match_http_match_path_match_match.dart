// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerRuleMatchHttpMatchPathMatchMatch({
  /// Exact type match.
  final pulumi.Input<String?>? exact,

  /// Prefix type match. Matches the value with the prefix.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exact': ?exact, 'prefix': ?prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
