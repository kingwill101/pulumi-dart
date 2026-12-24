// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costexplorer_cost_allocation_tag_cost_allocation_tag_args_doc}
/// The set of arguments for CostAllocationTag.
/// {@endtemplate}
/// {@macro pulumi_costexplorer_cost_allocation_tag_cost_allocation_tag_args_doc}
class const CostAllocationTagArgs({
  /// The status of a cost allocation tag. Valid values are `Active` and `Inactive`.
  required final pulumi.Input<String> status,

  /// The key for the cost allocation tag.
  required final pulumi.Input<String> tagKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': status, 'tagKey': tagKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tagKey: pulumi.decodeInput(map['tagKey'], pulumi.decodeString),
    );
  }
}
