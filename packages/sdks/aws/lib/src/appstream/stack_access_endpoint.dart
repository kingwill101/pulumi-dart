// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StackAccessEndpoint({
  /// Type of the interface endpoint. See the [`AccessEndpoint` AWS API documentation](https://docs.aws.amazon.com/appstream2/latest/APIReference/API_AccessEndpoint.html) for valid values.
  required final pulumi.Input<String> endpointType,

  /// ID of the VPC in which the interface endpoint is used.
  final pulumi.Input<String?>? vpceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpointType': endpointType, 'vpceId': ?vpceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      vpceId: pulumi.decodeOptionalInput(map['vpceId'], pulumi.decodeString),
    );
  }
}
