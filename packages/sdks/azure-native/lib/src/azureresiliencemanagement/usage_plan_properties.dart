// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of usage plan properties.
class const UsagePlanProperties({
  /// The type of the usage plan.
  final pulumi.Input<dynamic>? planType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'planType': ?planType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      planType: pulumi.decodeOptionalInput(map['planType'], (value) => value),
    );
  }
}
