// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedInferencesDedicatedInference({
  /// The date and time when the dedicated inference endpoint was created.
  required final pulumi.Input<String> createdAt,

  /// The unique ID of the dedicated inference endpoint.
  required final pulumi.Input<String> id,

  /// The name of the dedicated inference endpoint.
  required final pulumi.Input<String> name,

  /// The fully-qualified domain name of the private endpoint.
  required final pulumi.Input<String> privateEndpointFqdn,

  /// The list of provider model IDs for the dedicated inference endpoint.
  required final pulumi.Input<List<String>> providerModelIds,

  /// The fully-qualified domain name of the public endpoint, if enabled.
  required final pulumi.Input<String> publicEndpointFqdn,

  /// The region where the dedicated inference endpoint is deployed.
  required final pulumi.Input<String> region,

  /// The current status of the dedicated inference endpoint.
  required final pulumi.Input<String> status,

  /// The date and time when the dedicated inference endpoint was last updated.
  required final pulumi.Input<String> updatedAt,

  /// The UUID of the VPC the dedicated inference endpoint is deployed in.
  required final pulumi.Input<String> vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'name': name,
      'privateEndpointFqdn': privateEndpointFqdn,
      'providerModelIds': providerModelIds,
      'publicEndpointFqdn': publicEndpointFqdn,
      'region': region,
      'status': status,
      'updatedAt': updatedAt,
      'vpcUuid': vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateEndpointFqdn: pulumi.decodeInput(
        map['privateEndpointFqdn'],
        pulumi.decodeString,
      ),
      providerModelIds: pulumi.decodeInput(
        map['providerModelIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicEndpointFqdn: pulumi.decodeInput(
        map['publicEndpointFqdn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      vpcUuid: pulumi.decodeInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
