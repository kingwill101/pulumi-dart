// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_response.dart';

/// IP configuration profile child resource.
class const IPConfigurationProfileInterfaceEndpointResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// The reference of the subnet resource to create a container network interface ip configuration.
  final pulumi.Input<SubnetResponse?>? subnet,

  /// Sub Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
