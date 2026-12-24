// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateInstanceMarketOptionSpotOption({
  required final pulumi.Input<int> blockDurationMinutes,
  required final pulumi.Input<String> instanceInterruptionBehavior,
  required final pulumi.Input<String> maxPrice,
  required final pulumi.Input<String> spotInstanceType,
  required final pulumi.Input<String> validUntil,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockDurationMinutes': blockDurationMinutes,
      'instanceInterruptionBehavior': instanceInterruptionBehavior,
      'maxPrice': maxPrice,
      'spotInstanceType': spotInstanceType,
      'validUntil': validUntil,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockDurationMinutes: pulumi.decodeInput(
        map['blockDurationMinutes'],
        pulumi.decodeInt,
      ),
      instanceInterruptionBehavior: pulumi.decodeInput(
        map['instanceInterruptionBehavior'],
        pulumi.decodeString,
      ),
      maxPrice: pulumi.decodeInput(map['maxPrice'], pulumi.decodeString),
      spotInstanceType: pulumi.decodeInput(
        map['spotInstanceType'],
        pulumi.decodeString,
      ),
      validUntil: pulumi.decodeInput(map['validUntil'], pulumi.decodeString),
    );
  }
}
