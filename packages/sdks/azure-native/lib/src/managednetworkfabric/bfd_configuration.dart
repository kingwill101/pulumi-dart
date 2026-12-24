// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BFD configuration properties
class BfdConfiguration {
  /// Interval in milliseconds. Example: 300.
  final pulumi.Input<int?>? intervalInMilliSeconds;

  /// Multiplier for the Bfd Configuration. Example: 5.
  final pulumi.Input<int?>? multiplier;

  /// Creates a new [BfdConfiguration].
  /// [intervalInMilliSeconds] Interval in milliseconds. Example: 300.
  /// [multiplier] Multiplier for the Bfd Configuration. Example: 5.
  new({
    pulumi.Input<int?>? intervalInMilliSeconds,
    pulumi.Input<int?>? multiplier,
  }) : intervalInMilliSeconds =
           intervalInMilliSeconds ?? pulumi.Input.fromValue(300),
       multiplier = multiplier ?? pulumi.Input.fromValue(5);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalInMilliSeconds': ?intervalInMilliSeconds,
      'multiplier': ?multiplier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalInMilliSeconds: pulumi.decodeOptionalInput(
        map['intervalInMilliSeconds'],
        pulumi.decodeInt,
      ),
      multiplier: pulumi.decodeOptionalInput(
        map['multiplier'],
        pulumi.decodeInt,
      ),
    );
  }
}
