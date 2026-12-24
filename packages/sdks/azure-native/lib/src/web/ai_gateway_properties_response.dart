// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an AI gateway.
class const AiGatewayPropertiesResponse({
  /// The description of the resource.
  required final pulumi.Input<String> aiGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aiGatewayId': aiGatewayId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiGatewayId: pulumi.decodeInput(map['aiGatewayId'], pulumi.decodeString),
    );
  }
}
