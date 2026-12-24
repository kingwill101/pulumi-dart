// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_selection.dart';

/// Instance flexibility Policy allowing a mixture of VM shapes and provisioning models.
class const InstanceFlexibilityPolicy({
  /// Optional. List of instance selection options that the group will use when creating new VMs.
  final pulumi.Input<List<InstanceSelection>?>? instanceSelectionList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSelectionList':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceSelection>,
            List<Map<String, dynamic>>
          >(
            instanceSelectionList,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceSelection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSelectionList: pulumi.decodeOptionalInput(
        map['instanceSelectionList'],
        (value) => pulumi.decodeObjectList(value, InstanceSelection.fromMap),
      ),
    );
  }
}
