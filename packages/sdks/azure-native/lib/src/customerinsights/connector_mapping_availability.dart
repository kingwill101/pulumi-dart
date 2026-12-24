// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frequency_types.dart';

/// Connector mapping property availability.
class const ConnectorMappingAvailability({
  /// The frequency to update.
  final pulumi.Input<FrequencyTypes?>? frequency,

  /// The interval of the given frequency to use.
  required final pulumi.Input<int> interval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': ?pulumi.Input.mapOptionalInputValue<FrequencyTypes, String>(
        frequency,
        (value) => value.wireValue,
      ),
      'interval': interval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeEnumOptionalInput(
        map['frequency'],
        FrequencyTypes.fromValue,
      ),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
    );
  }
}
