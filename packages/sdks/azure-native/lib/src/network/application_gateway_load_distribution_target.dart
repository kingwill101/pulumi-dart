// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Load Distribution Target of an application gateway.
class const ApplicationGatewayLoadDistributionTarget({
  /// Backend address pool resource of the application gateway.
  final pulumi.Input<SubResource?>? backendAddressPool,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the load distribution policy that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Weight per server. Range between 1 and 100.
  final pulumi.Input<int?>? weightPerServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(backendAddressPool, (value) => value.toMap()),
      'id': ?id,
      'name': ?name,
      'weightPerServer': ?weightPerServer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPool: pulumi.decodeOptionalObjectInput(
        map['backendAddressPool'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      weightPerServer: pulumi.decodeOptionalInput(
        map['weightPerServer'],
        pulumi.decodeInt,
      ),
    );
  }
}
