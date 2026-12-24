// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceInstanceMarketOptionsSpotOptions({
  /// The behavior when a Spot Instance is interrupted. Valid values include `hibernate`, `stop`, `terminate` . The default is `terminate`.
  final pulumi.Input<String?>? instanceInterruptionBehavior,

  /// The maximum hourly price that you're willing to pay for a Spot Instance.
  final pulumi.Input<String?>? maxPrice,

  /// The Spot Instance request type. Valid values include `one-time`, `persistent`. Persistent Spot Instance requests are only supported when the instance interruption behavior is either hibernate or stop. The default is `one-time`.
  final pulumi.Input<String?>? spotInstanceType,

  /// The end date of the request, in UTC format (YYYY-MM-DDTHH:MM:SSZ). Supported only for persistent requests.
  final pulumi.Input<String?>? validUntil,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceInterruptionBehavior': ?instanceInterruptionBehavior,
      'maxPrice': ?maxPrice,
      'spotInstanceType': ?spotInstanceType,
      'validUntil': ?validUntil,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
