// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceConcurrencyControlOption({
  /// The policy.
  final pulumi.Input<dynamic>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': ?policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], (value) => value),
    );
  }
}
