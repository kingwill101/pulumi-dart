// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workers_script_migrations_step_renamed_class.dart';
import 'workers_script_migrations_step_transferred_class.dart';

class const WorkersScriptMigrationsStep({
  /// A list of classes to delete Durable Object namespaces from.
  final pulumi.Input<List<String>?>? deletedClasses,

  /// A list of classes to create Durable Object namespaces from.
  final pulumi.Input<List<String>?>? newClasses,

  /// A list of classes to create Durable Object namespaces with SQLite from.
  final pulumi.Input<List<String>?>? newSqliteClasses,

  /// A list of classes with Durable Object namespaces that were renamed.
  final pulumi.Input<List<WorkersScriptMigrationsStepRenamedClass>?>?
  renamedClasses,

  /// A list of transfers for Durable Object namespaces from a different Worker and class to a class defined in this Worker.
  final pulumi.Input<List<WorkersScriptMigrationsStepTransferredClass>?>?
  transferredClasses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletedClasses': ?deletedClasses,
      'newClasses': ?newClasses,
      'newSqliteClasses': ?newSqliteClasses,
      'renamedClasses':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkersScriptMigrationsStepRenamedClass>,
            List<Map<String, dynamic>>
          >(
            renamedClasses,
            (value) =>
                pulumi.Input.encodeList<
                  WorkersScriptMigrationsStepRenamedClass,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transferredClasses':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkersScriptMigrationsStepTransferredClass>,
            List<Map<String, dynamic>>
          >(
            transferredClasses,
            (value) =>
                pulumi.Input.encodeList<
                  WorkersScriptMigrationsStepTransferredClass,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletedClasses: pulumi.decodeOptionalInput(
        map['deletedClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      newClasses: pulumi.decodeOptionalInput(
        map['newClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      newSqliteClasses: pulumi.decodeOptionalInput(
        map['newSqliteClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      renamedClasses: pulumi.decodeOptionalInput(
        map['renamedClasses'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkersScriptMigrationsStepRenamedClass.fromMap,
        ),
      ),
      transferredClasses: pulumi.decodeOptionalInput(
        map['transferredClasses'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkersScriptMigrationsStepTransferredClass.fromMap,
        ),
      ),
    );
  }
}
