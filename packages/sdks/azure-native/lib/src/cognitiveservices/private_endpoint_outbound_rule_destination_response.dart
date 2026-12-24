// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Private Endpoint destination for an outbound rule.
class const PrivateEndpointOutboundRuleDestinationResponse({
  /// The Azure resource ID of the target private endpoint service.
  final pulumi.Input<String?>? serviceResourceId,

  /// The subresource of the target service to connect to.
  final pulumi.Input<String?>? subresourceTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceResourceId': ?serviceResourceId,
      'subresourceTarget': ?subresourceTarget,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceResourceId: pulumi.decodeOptionalInput(
        map['serviceResourceId'],
        pulumi.decodeString,
      ),
      subresourceTarget: pulumi.decodeOptionalInput(
        map['subresourceTarget'],
        pulumi.decodeString,
      ),
    );
  }
}
