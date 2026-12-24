// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connector mapping property availability.
class const ConnectorMappingAvailabilityResponse({
  /// The frequency to update.
  final pulumi.Input<String?>? frequency,

  /// The interval of the given frequency to use.
  required final pulumi.Input<int> interval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'frequency': ?frequency, 'interval': interval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
    );
  }
}
