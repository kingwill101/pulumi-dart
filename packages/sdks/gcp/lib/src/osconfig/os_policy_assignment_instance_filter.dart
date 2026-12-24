// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_instance_filter_exclusion_label.dart';
import 'os_policy_assignment_instance_filter_inclusion_label.dart';
import 'os_policy_assignment_instance_filter_inventory.dart';

class const OsPolicyAssignmentInstanceFilter({
  /// Target all VMs in the project. If true, no other criteria
  /// is permitted.
  final pulumi.Input<bool?>? all,

  /// List of label sets used for VM exclusion. If
  /// the list has more than one label set, the VM is excluded if any of the label
  /// sets are applicable for the VM. Structure is
  /// documented below.
  final pulumi.Input<List<OsPolicyAssignmentInstanceFilterExclusionLabel>?>?
  exclusionLabels,

  /// List of label sets used for VM inclusion. If
  /// the list has more than one `LabelSet`, the VM is included if any of the
  /// label sets are applicable for the VM. Structure is
  /// documented below.
  final pulumi.Input<List<OsPolicyAssignmentInstanceFilterInclusionLabel>?>?
  inclusionLabels,

  /// List of inventories to select VMs. A VM is
  /// selected if its inventory data matches at least one of the following
  /// inventories. Structure is documented below.
  final pulumi.Input<List<OsPolicyAssignmentInstanceFilterInventory>?>?
  inventories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'all': ?all,
      'exclusionLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<OsPolicyAssignmentInstanceFilterExclusionLabel>,
            List<Map<String, dynamic>>
          >(
            exclusionLabels,
            (value) =>
                pulumi.Input.encodeList<
                  OsPolicyAssignmentInstanceFilterExclusionLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inclusionLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<OsPolicyAssignmentInstanceFilterInclusionLabel>,
            List<Map<String, dynamic>>
          >(
            inclusionLabels,
            (value) =>
                pulumi.Input.encodeList<
                  OsPolicyAssignmentInstanceFilterInclusionLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inventories':
          ?pulumi.Input.mapOptionalInputValue<
            List<OsPolicyAssignmentInstanceFilterInventory>,
            List<Map<String, dynamic>>
          >(
            inventories,
            (value) =>
                pulumi.Input.encodeList<
                  OsPolicyAssignmentInstanceFilterInventory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(map['all'], pulumi.decodeBool),
      exclusionLabels: pulumi.decodeOptionalInput(
        map['exclusionLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          OsPolicyAssignmentInstanceFilterExclusionLabel.fromMap,
        ),
      ),
      inclusionLabels: pulumi.decodeOptionalInput(
        map['inclusionLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          OsPolicyAssignmentInstanceFilterInclusionLabel.fromMap,
        ),
      ),
      inventories: pulumi.decodeOptionalInput(
        map['inventories'],
        (value) => pulumi.decodeObjectList(
          value,
          OsPolicyAssignmentInstanceFilterInventory.fromMap,
        ),
      ),
    );
  }
}
