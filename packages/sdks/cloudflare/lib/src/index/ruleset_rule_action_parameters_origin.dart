// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersOrigin({
  /// A resolved host to route to.
  final pulumi.Input<String?>? host,

  /// A destination port to route to.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'host': ?host, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
