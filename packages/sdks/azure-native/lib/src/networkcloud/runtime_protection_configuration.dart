// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class RuntimeProtectionConfiguration {
  /// The mode of operation for runtime protection.
  final pulumi.Input<dynamic>? enforcementLevel;

  /// Creates a new [RuntimeProtectionConfiguration].
  /// [enforcementLevel] The mode of operation for runtime protection.
  new({pulumi.Input<dynamic>? enforcementLevel})
    : enforcementLevel = enforcementLevel ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enforcementLevel': ?enforcementLevel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcementLevel: pulumi.decodeOptionalInput(
        map['enforcementLevel'],
        (value) => value,
      ),
    );
  }
}
