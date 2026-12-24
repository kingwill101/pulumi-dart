// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_physical_replication_slot_physical_replication_slot_args_doc}
/// The set of arguments for PhysicalReplicationSlot.
/// {@endtemplate}
/// {@macro pulumi_index_physical_replication_slot_physical_replication_slot_args_doc}
class const PhysicalReplicationSlotArgs({
  /// The name of the replication slot.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
