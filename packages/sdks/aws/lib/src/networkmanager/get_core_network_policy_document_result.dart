// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_policy_document_attachment_policy.dart';
import 'get_core_network_policy_document_attachment_routing_policy_rule.dart';
import 'get_core_network_policy_document_core_network_configuration.dart';
import 'get_core_network_policy_document_network_function_group.dart';
import 'get_core_network_policy_document_routing_policy.dart';
import 'get_core_network_policy_document_segment.dart';
import 'get_core_network_policy_document_segment_action.dart';

/// Result data returned by getCoreNetworkPolicyDocument.
class const GetCoreNetworkPolicyDocumentResult({
  final List<GetCoreNetworkPolicyDocumentAttachmentPolicy>? attachmentPolicies,
  final List<GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRule>?
  attachmentRoutingPolicyRules,
  final List<GetCoreNetworkPolicyDocumentCoreNetworkConfiguration>?
  coreNetworkConfigurations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Standard JSON policy document rendered based on the arguments above.
  final String? json,
  final List<GetCoreNetworkPolicyDocumentNetworkFunctionGroup>?
  networkFunctionGroups,
  final List<GetCoreNetworkPolicyDocumentRoutingPolicy>? routingPolicies,
  final List<GetCoreNetworkPolicyDocumentSegmentAction>? segmentActions,
  final List<GetCoreNetworkPolicyDocumentSegment>? segments,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentPolicies': ?switch (attachmentPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCoreNetworkPolicyDocumentAttachmentPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'attachmentRoutingPolicyRules': ?switch (attachmentRoutingPolicyRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'coreNetworkConfigurations': ?switch (coreNetworkConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCoreNetworkPolicyDocumentCoreNetworkConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'json': ?json,
      'networkFunctionGroups': ?switch (networkFunctionGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCoreNetworkPolicyDocumentNetworkFunctionGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'routingPolicies': ?switch (routingPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCoreNetworkPolicyDocumentRoutingPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'segmentActions': ?switch (segmentActions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCoreNetworkPolicyDocumentSegmentAction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'segments': ?switch (segments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCoreNetworkPolicyDocumentSegment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentPolicies: pulumi.decodeOptional(
        map['attachmentPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentAttachmentPolicy.fromMap,
        ),
      ),
      attachmentRoutingPolicyRules: pulumi.decodeOptional(
        map['attachmentRoutingPolicyRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentAttachmentRoutingPolicyRule.fromMap,
        ),
      ),
      coreNetworkConfigurations: pulumi.decodeOptional(
        map['coreNetworkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentCoreNetworkConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      json: pulumi.decodeOptional(map['json'], pulumi.decodeString),
      networkFunctionGroups: pulumi.decodeOptional(
        map['networkFunctionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentNetworkFunctionGroup.fromMap,
        ),
      ),
      routingPolicies: pulumi.decodeOptional(
        map['routingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentRoutingPolicy.fromMap,
        ),
      ),
      segmentActions: pulumi.decodeOptional(
        map['segmentActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentSegmentAction.fromMap,
        ),
      ),
      segments: pulumi.decodeOptional(
        map['segments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentSegment.fromMap,
        ),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
