// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Load Distribution Target of an application gateway.
class const ApplicationGatewayLoadDistributionTargetResponse({
  /// Backend address pool resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? backendAddressPool,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the load distribution policy that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Type of the resource.
  required final pulumi.Input<String> type,

  /// Weight per server. Range between 1 and 100.
  final pulumi.Input<int?>? weightPerServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(backendAddressPool, (value) => value.toMap()),
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'type': type,
      'weightPerServer': ?weightPerServer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPool: pulumi.decodeOptionalObjectInput(
        map['backendAddressPool'],
        SubResourceResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      weightPerServer: pulumi.decodeOptionalInput(
        map['weightPerServer'],
        pulumi.decodeInt,
      ),
    );
  }
}
