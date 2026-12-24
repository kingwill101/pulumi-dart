// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GatewayAPIConfig contains the desired config of Gateway API on this cluster.
class const GatewayAPIConfigResponseContainerV1beta1({
  /// The Gateway API release channel to use for Gateway API.
  required final pulumi.Input<String> channel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'channel': channel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
    );
  }
}
