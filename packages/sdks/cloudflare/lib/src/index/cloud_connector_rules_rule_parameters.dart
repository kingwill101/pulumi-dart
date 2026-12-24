// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CloudConnectorRulesRuleParameters({
  /// Host to perform Cloud Connection to
  final pulumi.Input<String?>? host,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'host': ?host};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
    );
  }
}
