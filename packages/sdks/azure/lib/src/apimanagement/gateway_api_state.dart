// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GatewayApi resources.
class const GatewayApiState({
  /// The Identifier of the API Management API within the API Management Service. Changing this forces a new API Management Gateway API to be created.
  final pulumi.Input<String?>? apiId,

  /// The Identifier for the API Management Gateway. Changing this forces a new API Management Gateway API to be created.
  final pulumi.Input<String?>? gatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiId': ?apiId, 'gatewayId': ?gatewayId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      gatewayId: pulumi.decodeOptionalInput(
        map['gatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
