// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_policy_document_attachment_policy.dart';
import 'get_core_network_policy_document_attachment_routing_policy_rule.dart';
import 'get_core_network_policy_document_core_network_configuration.dart';
import 'get_core_network_policy_document_network_function_group.dart';
import 'get_core_network_policy_document_routing_policy.dart';
import 'get_core_network_policy_document_segment.dart';
import 'get_core_network_policy_document_segment_action.dart';

/// {@template pulumi_networkmanager_get_core_network_policy_document_get_core_network_policy_document_args_doc}
/// Arguments for getCoreNetworkPolicyDocument.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_get_core_network_policy_document_get_core_network_policy_document_args_doc}
class const GetCoreNetworkPolicyDocumentArgs({
  /// In a core network, all attachments use the block argument `attachmentPolicies` section to map an attachment to a segment. Instead of manually associating a segment to each attachment, attachments use tags, and then the tags are used to associate the attachment to the specified segment. Detailed below.
  final pulumi.Input<List<GetCoreNetworkPolicyDocumentAttachmentPolicy>?>?
  attachmentPolicies,

  /// Block argument that applies routing policies to attachments. Available in policy version `2025.11` and later. Detailed below.
  final pulumi.Input<
    List<GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRule>?
  >?
  attachmentRoutingPolicyRules,

  /// Core network configuration section that defines the Regions where a core network should operate. For AWS Regions that are defined in the policy, the core network creates a Core Network Edge where you can connect attachments. After it's created, each Core Network Edge is peered with every other defined Region and is configured with consistent segment and routing across all Regions. Regions cannot be removed until the associated attachments are deleted. Detailed below.
  required final pulumi.Input<
    List<GetCoreNetworkPolicyDocumentCoreNetworkConfiguration>
  >
  coreNetworkConfigurations,

  /// Block argument that defines the service insertion actions you want to include. Detailed below.
  final pulumi.Input<List<GetCoreNetworkPolicyDocumentNetworkFunctionGroup>?>?
  networkFunctionGroups,

  /// Block argument that defines routing policies for controlling route propagation. Routing policies allow you to filter, modify, and control BGP routes advertised to and from your core network. Available in policy version `2025.11` and later. Detailed below.
  final pulumi.Input<List<GetCoreNetworkPolicyDocumentRoutingPolicy>?>?
  routingPolicies,

  /// Block argument that defines how routing works between segments. By default, attachments can only communicate with other attachments in the same segment. Detailed below.
  final pulumi.Input<List<GetCoreNetworkPolicyDocumentSegmentAction>?>?
  segmentActions,

  /// Block argument that defines the different segments in the network. Here you can provide descriptions, change defaults, and provide explicit Regional operational and route filters. The names defined for each segment are used in the `segmentActions` and `attachmentPolicies` section. Each segment is created, and operates, as a completely separated routing domain. By default, attachments can only communicate with other attachments in the same segment. Detailed below.
  required final pulumi.Input<List<GetCoreNetworkPolicyDocumentSegment>>
  segments,

  /// Version of the core network policy. Valid values: `2021.12`, `2025.11`. Default: `2021.12`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetCoreNetworkPolicyDocumentAttachmentPolicy>,
            List<Map<String, dynamic>>
          >(
            attachmentPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentAttachmentPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attachmentRoutingPolicyRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRule>,
            List<Map<String, dynamic>>
          >(
            attachmentRoutingPolicyRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'coreNetworkConfigurations':
          pulumi.Input.mapInputValue<
            List<GetCoreNetworkPolicyDocumentCoreNetworkConfiguration>,
            List<Map<String, dynamic>>
          >(
            coreNetworkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentCoreNetworkConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkFunctionGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetCoreNetworkPolicyDocumentNetworkFunctionGroup>,
            List<Map<String, dynamic>>
          >(
            networkFunctionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentNetworkFunctionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetCoreNetworkPolicyDocumentRoutingPolicy>,
            List<Map<String, dynamic>>
          >(
            routingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentRoutingPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'segmentActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetCoreNetworkPolicyDocumentSegmentAction>,
            List<Map<String, dynamic>>
          >(
            segmentActions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentSegmentAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'segments':
          pulumi.Input.mapInputValue<
            List<GetCoreNetworkPolicyDocumentSegment>,
            List<Map<String, dynamic>>
          >(
            segments,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentSegment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentPolicies: pulumi.decodeOptionalInput(
        map['attachmentPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentAttachmentPolicy.fromMap,
        ),
      ),
      attachmentRoutingPolicyRules: pulumi.decodeOptionalInput(
        map['attachmentRoutingPolicyRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRule.fromMap,
        ),
      ),
      coreNetworkConfigurations: pulumi.decodeInput(
        map['coreNetworkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentCoreNetworkConfiguration.fromMap,
        ),
      ),
      networkFunctionGroups: pulumi.decodeOptionalInput(
        map['networkFunctionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentNetworkFunctionGroup.fromMap,
        ),
      ),
      routingPolicies: pulumi.decodeOptionalInput(
        map['routingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentRoutingPolicy.fromMap,
        ),
      ),
      segmentActions: pulumi.decodeOptionalInput(
        map['segmentActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentSegmentAction.fromMap,
        ),
      ),
      segments: pulumi.decodeInput(
        map['segments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentSegment.fromMap,
        ),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
