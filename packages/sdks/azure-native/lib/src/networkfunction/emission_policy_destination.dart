// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Emission policy destination properties.
class const EmissionPolicyDestination({
  /// Emission destination type.
  final pulumi.Input<dynamic>? destinationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destinationType': ?destinationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationType: pulumi.decodeOptionalInput(
        map['destinationType'],
        (value) => value,
      ),
    );
  }
}
