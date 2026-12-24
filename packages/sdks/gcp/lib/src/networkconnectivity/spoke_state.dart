// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spoke_gateway.dart';
import 'spoke_linked_interconnect_attachments.dart';
import 'spoke_linked_producer_vpc_network.dart';
import 'spoke_linked_router_appliance_instances.dart';
import 'spoke_linked_vpc_network.dart';
import 'spoke_linked_vpn_tunnels.dart';
import 'spoke_reason.dart';

/// Input properties used for looking up and filtering Spoke resources.
class const SpokeState({
  /// Output only. The time the spoke was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of the spoke.
  final pulumi.Input<String?>? description,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// This is a gateway that can apply specialized processing to traffic going through it.
  /// Structure is documented below.
  final pulumi.Input<SpokeGateway?>? gateway,

  /// The name of the group that this spoke is associated with.
  final pulumi.Input<String?>? group,

  /// Immutable. The URI of the hub that this spoke is attached to.
  final pulumi.Input<String?>? hub,

  /// Optional labels in key:value format. For more information about labels, see [Requirements for labels](https://docs.cloud.google.com/resource-manager/docs/creating-managing-labels#requirements).
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// A collection of VLAN attachment resources. These resources should be redundant attachments that all advertise the same prefixes to Google Cloud. Alternatively, in active/passive configurations, all attachments should be capable of advertising the same prefixes.
  /// Structure is documented below.
  final pulumi.Input<SpokeLinkedInterconnectAttachments?>?
  linkedInterconnectAttachments,

  /// Producer VPC network that is associated with the spoke.
  /// Structure is documented below.
  final pulumi.Input<SpokeLinkedProducerVpcNetwork?>? linkedProducerVpcNetwork,

  /// The URIs of linked Router appliance resources
  /// Structure is documented below.
  final pulumi.Input<SpokeLinkedRouterApplianceInstances?>?
  linkedRouterApplianceInstances,

  /// VPC network that is associated with the spoke.
  /// Structure is documented below.
  final pulumi.Input<SpokeLinkedVpcNetwork?>? linkedVpcNetwork,

  /// The URIs of linked VPN tunnel resources
  /// Structure is documented below.
  final pulumi.Input<SpokeLinkedVpnTunnels?>? linkedVpnTunnels,

  /// The location for the resource
  final pulumi.Input<String?>? location,

  /// Immutable. The name of the spoke. Spoke names must be unique.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The reasons for the current state in the lifecycle
  /// Structure is documented below.
  final pulumi.Input<List<SpokeReason>?>? reasons,

  /// Output only. The current lifecycle state of this spoke.
  final pulumi.Input<String?>? state,

  /// Output only. The Google-generated UUID for the spoke. This value is unique across all spoke resources. If a spoke is deleted and another with the same name is created, the new spoke is assigned a different unique_id.
  final pulumi.Input<String?>? uniqueId,

  /// Output only. The time the spoke was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'gateway':
          ?pulumi.Input.mapOptionalInputValue<
            SpokeGateway,
            Map<String, dynamic>
          >(gateway, (value) => value.toMap()),
      'group': ?group,
      'hub': ?hub,
      'labels': ?labels,
      'linkedInterconnectAttachments':
          ?pulumi.Input.mapOptionalInputValue<
            SpokeLinkedInterconnectAttachments,
            Map<String, dynamic>
          >(linkedInterconnectAttachments, (value) => value.toMap()),
      'linkedProducerVpcNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SpokeLinkedProducerVpcNetwork,
            Map<String, dynamic>
          >(linkedProducerVpcNetwork, (value) => value.toMap()),
      'linkedRouterApplianceInstances':
          ?pulumi.Input.mapOptionalInputValue<
            SpokeLinkedRouterApplianceInstances,
            Map<String, dynamic>
          >(linkedRouterApplianceInstances, (value) => value.toMap()),
      'linkedVpcNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SpokeLinkedVpcNetwork,
            Map<String, dynamic>
          >(linkedVpcNetwork, (value) => value.toMap()),
      'linkedVpnTunnels':
          ?pulumi.Input.mapOptionalInputValue<
            SpokeLinkedVpnTunnels,
            Map<String, dynamic>
          >(linkedVpnTunnels, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'reasons':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpokeReason>,
            List<Map<String, dynamic>>
          >(
            reasons,
            (value) =>
                pulumi.Input.encodeList<SpokeReason, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'state': ?state,
      'uniqueId': ?uniqueId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gateway: pulumi.decodeOptionalObjectInput(
        map['gateway'],
        SpokeGateway.fromMap,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      hub: pulumi.decodeOptionalInput(map['hub'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linkedInterconnectAttachments: pulumi.decodeOptionalObjectInput(
        map['linkedInterconnectAttachments'],
        SpokeLinkedInterconnectAttachments.fromMap,
      ),
      linkedProducerVpcNetwork: pulumi.decodeOptionalObjectInput(
        map['linkedProducerVpcNetwork'],
        SpokeLinkedProducerVpcNetwork.fromMap,
      ),
      linkedRouterApplianceInstances: pulumi.decodeOptionalObjectInput(
        map['linkedRouterApplianceInstances'],
        SpokeLinkedRouterApplianceInstances.fromMap,
      ),
      linkedVpcNetwork: pulumi.decodeOptionalObjectInput(
        map['linkedVpcNetwork'],
        SpokeLinkedVpcNetwork.fromMap,
      ),
      linkedVpnTunnels: pulumi.decodeOptionalObjectInput(
        map['linkedVpnTunnels'],
        SpokeLinkedVpnTunnels.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reasons: pulumi.decodeOptionalInput(
        map['reasons'],
        (value) => pulumi.decodeObjectList(value, SpokeReason.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uniqueId: pulumi.decodeOptionalInput(
        map['uniqueId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
