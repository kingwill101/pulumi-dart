// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointNetworkInterface({
  /// Identifier of the Elastic Network Interface (ENI).
  final pulumi.Input<String?>? networkInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'networkInterfaceId': ?networkInterfaceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
