// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Emission policy destination properties.
class const EmissionPolicyDestinationResponse({
  /// Emission destination type.
  final pulumi.Input<String?>? destinationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destinationType': ?destinationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationType: pulumi.decodeOptionalInput(
        map['destinationType'],
        pulumi.decodeString,
      ),
    );
  }
}
