// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchTemplateInstanceMarketOptionsSpotOptions({
  /// The required duration in minutes. This value must be a multiple of 60.
  final pulumi.Input<int?>? blockDurationMinutes,

  /// The behavior when a Spot Instance is interrupted. Can be `hibernate`,
  /// `stop`, or `terminate`. (Default: `terminate`).
  final pulumi.Input<String?>? instanceInterruptionBehavior,

  /// The maximum hourly price you're willing to pay for the Spot Instances.
  final pulumi.Input<String?>? maxPrice,

  /// The Spot Instance request type. Can be `one-time`, or `persistent`.
  final pulumi.Input<String?>? spotInstanceType,

  /// The end date of the request.
  final pulumi.Input<String?>? validUntil,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockDurationMinutes': ?blockDurationMinutes,
      'instanceInterruptionBehavior': ?instanceInterruptionBehavior,
      'maxPrice': ?maxPrice,
      'spotInstanceType': ?spotInstanceType,
      'validUntil': ?validUntil,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockDurationMinutes: pulumi.decodeOptionalInput(
        map['blockDurationMinutes'],
        pulumi.decodeInt,
      ),
      instanceInterruptionBehavior: pulumi.decodeOptionalInput(
        map['instanceInterruptionBehavior'],
        pulumi.decodeString,
      ),
      maxPrice: pulumi.decodeOptionalInput(
        map['maxPrice'],
        pulumi.decodeString,
      ),
      spotInstanceType: pulumi.decodeOptionalInput(
        map['spotInstanceType'],
        pulumi.decodeString,
      ),
      validUntil: pulumi.decodeOptionalInput(
        map['validUntil'],
        pulumi.decodeString,
      ),
    );
  }
}
