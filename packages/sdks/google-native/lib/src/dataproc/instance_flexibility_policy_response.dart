// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_selection_response.dart';
import 'instance_selection_result_response.dart';

/// Instance flexibility Policy allowing a mixture of VM shapes and provisioning models.
class const InstanceFlexibilityPolicyResponse({
  /// Optional. List of instance selection options that the group will use when creating new VMs.
  required final pulumi.Input<List<InstanceSelectionResponse>>
  instanceSelectionList,

  /// A list of instance selection results in the group.
  required final pulumi.Input<List<InstanceSelectionResultResponse>>
  instanceSelectionResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSelectionList':
          pulumi.Input.mapInputValue<
            List<InstanceSelectionResponse>,
            List<Map<String, dynamic>>
          >(
            instanceSelectionList,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceSelectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceSelectionResults':
          pulumi.Input.mapInputValue<
            List<InstanceSelectionResultResponse>,
            List<Map<String, dynamic>>
          >(
            instanceSelectionResults,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceSelectionResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSelectionList: pulumi.decodeInput(
        map['instanceSelectionList'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceSelectionResponse.fromMap),
      ),
      instanceSelectionResults: pulumi.decodeInput(
        map['instanceSelectionResults'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceSelectionResultResponse.fromMap,
        ),
      ),
    );
  }
}
