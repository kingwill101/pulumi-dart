// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_appliance_instance_networkconnectivity_v1alpha1.dart';

/// {@template pulumi_networkconnectivity_v1alpha1_spoke_networkconnectivity_v1alpha1_args_doc}
/// The set of arguments for Spoke.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_v1alpha1_spoke_networkconnectivity_v1alpha1_args_doc}
class const SpokeNetworkconnectivityV1alpha1Args({
  /// The time when the Spoke was created.
  final pulumi.Input<String?>? createTime,

  /// Short description of the spoke resource
  final pulumi.Input<String?>? description,

  /// The resource URL of the hub resource that the spoke is attached to
  final pulumi.Input<String?>? hub,

  /// User-defined labels.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The URIs of linked interconnect attachment resources
  final pulumi.Input<List<String>?>? linkedInterconnectAttachments,

  /// The URIs of linked Router appliance resources
  final pulumi.Input<List<RouterApplianceInstanceNetworkconnectivityV1alpha1>?>?
  linkedRouterApplianceInstances,

  /// The URIs of linked VPN tunnel resources
  final pulumi.Input<List<String>?>? linkedVpnTunnels,
  final pulumi.Input<String?>? location,

  /// Immutable. The name of a Spoke resource.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server guarantees that a request doesn't result in creation of duplicate commitments for at least 60 minutes. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Optional. Unique id for the Spoke to create.
  final pulumi.Input<String?>? spokeId,

  /// The time when the Spoke was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'hub': ?hub,
      'labels': ?labels,
      'linkedInterconnectAttachments': ?linkedInterconnectAttachments,
      'linkedRouterApplianceInstances':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterApplianceInstanceNetworkconnectivityV1alpha1>,
            List<Map<String, dynamic>>
          >(
            linkedRouterApplianceInstances,
            (value) =>
                pulumi.Input.encodeList<
                  RouterApplianceInstanceNetworkconnectivityV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedVpnTunnels': ?linkedVpnTunnels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'requestId': ?requestId,
      'spokeId': ?spokeId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hub: pulumi.decodeOptionalInput(map['hub'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linkedInterconnectAttachments: pulumi.decodeOptionalInput(
        map['linkedInterconnectAttachments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      linkedRouterApplianceInstances: pulumi.decodeOptionalInput(
        map['linkedRouterApplianceInstances'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterApplianceInstanceNetworkconnectivityV1alpha1.fromMap,
        ),
      ),
      linkedVpnTunnels: pulumi.decodeOptionalInput(
        map['linkedVpnTunnels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      spokeId: pulumi.decodeOptionalInput(map['spokeId'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
