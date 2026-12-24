// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The gateway details.
class const GatewayDetails({
  /// Gateway resource to be associated with the server.
  final pulumi.Input<String?>? gatewayResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gatewayResourceId': ?gatewayResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayResourceId: pulumi.decodeOptionalInput(
        map['gatewayResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
