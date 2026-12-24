// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_policy_document_segment_action_via_with_edge_override.dart';

class const GetCoreNetworkPolicyDocumentSegmentActionVia({
  /// List of strings. The network function group to use for the service insertion action.
  final pulumi.Input<List<String>?>? networkFunctionGroups,

  /// Any edge overrides and the preferred edge to use. Detailed below.
  final pulumi.Input<
    List<GetCoreNetworkPolicyDocumentSegmentActionViaWithEdgeOverride>?
  >?
  withEdgeOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFunctionGroups': ?networkFunctionGroups,
      'withEdgeOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetCoreNetworkPolicyDocumentSegmentActionViaWithEdgeOverride>,
            List<Map<String, dynamic>>
          >(
            withEdgeOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentSegmentActionViaWithEdgeOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFunctionGroups: pulumi.decodeOptionalInput(
        map['networkFunctionGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      withEdgeOverrides: pulumi.decodeOptionalInput(
        map['withEdgeOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentSegmentActionViaWithEdgeOverride.fromMap,
        ),
      ),
    );
  }
}
