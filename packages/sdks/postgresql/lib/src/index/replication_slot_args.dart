// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_replication_slot_replication_slot_args_doc}
/// The set of arguments for ReplicationSlot.
/// {@endtemplate}
/// {@macro pulumi_index_replication_slot_replication_slot_args_doc}
class const ReplicationSlotArgs({
  /// Which database to create the replication slot on. Defaults to provider database.
  final pulumi.Input<String?>? database,

  /// The name of the replication slot.
  final pulumi.Input<String?>? name,

  /// Sets the output plugin.
  required final pulumi.Input<String> plugin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'name': ?name,
      'plugin': plugin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      plugin: pulumi.decodeInput(map['plugin'], pulumi.decodeString),
    );
  }
}
