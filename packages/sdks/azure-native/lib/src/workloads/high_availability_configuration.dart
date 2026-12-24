// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the high availability configuration.
class const HighAvailabilityConfiguration({
  /// The high availability type.
  required final pulumi.Input<dynamic> highAvailabilityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'highAvailabilityType': highAvailabilityType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      highAvailabilityType: pulumi.decodeInput(
        map['highAvailabilityType'],
        (value) => value,
      ),
    );
  }
}
