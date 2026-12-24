// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageBuilderAccessEndpoint({
  /// Type of interface endpoint. For valid values, refer to the [AWS documentation](https://docs.aws.amazon.com/appstream2/latest/APIReference/API_AccessEndpoint.html).
  required final pulumi.Input<String> endpointType,

  /// Identifier (ID) of the interface VPC endpoint.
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
