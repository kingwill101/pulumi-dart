// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConfigurationShadowProductionVariantCapacityReservationConfig({
  /// Capacity reservation preference. Valid value is `capacity-reservations-only`. When set to `capacity-reservations-only`, SageMaker AI launches instances only into an ML capacity reservation; if no capacity is available, the instances fail to launch.
  final pulumi.Input<String?>? capacityReservationPreference,

  /// ARN that uniquely identifies the ML capacity reservation that SageMaker AI applies when it deploys the endpoint.
  final pulumi.Input<String?>? mlReservationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationPreference': ?capacityReservationPreference,
      'mlReservationArn': ?mlReservationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationPreference: pulumi.decodeOptionalInput(
        map['capacityReservationPreference'],
        pulumi.decodeString,
      ),
      mlReservationArn: pulumi.decodeOptionalInput(
        map['mlReservationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
