// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateDeploymentPropertiesPlacement({
  /// The availability domain.
  final pulumi.Input<String?>? availabilityDomain,

  /// The fault domain.
  final pulumi.Input<String?>? faultDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityDomain': ?availabilityDomain,
      'faultDomain': ?faultDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityDomain: pulumi.decodeOptionalInput(
        map['availabilityDomain'],
        pulumi.decodeString,
      ),
      faultDomain: pulumi.decodeOptionalInput(
        map['faultDomain'],
        pulumi.decodeString,
      ),
    );
  }
}
