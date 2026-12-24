// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_script_migrations_renamed_class.dart';
import 'worker_script_migrations_step.dart';
import 'worker_script_migrations_transferred_class.dart';

class const WorkerScriptMigrations({
  /// A list of classes to delete Durable Object namespaces from.
  final pulumi.Input<List<String>?>? deletedClasses,

  /// A list of classes to create Durable Object namespaces from.
  final pulumi.Input<List<String>?>? newClasses,

  /// A list of classes to create Durable Object namespaces with SQLite from.
  final pulumi.Input<List<String>?>? newSqliteClasses,

  /// Tag to set as the latest migration tag.
  final pulumi.Input<String?>? newTag,

  /// Tag used to verify against the latest migration tag for this Worker. If they don't match, the upload is rejected.
  final pulumi.Input<String?>? oldTag,

  /// A list of classes with Durable Object namespaces that were renamed.
  final pulumi.Input<List<WorkerScriptMigrationsRenamedClass>?>? renamedClasses,

  /// Migrations to apply in order.
  final pulumi.Input<List<WorkerScriptMigrationsStep>?>? steps,

  /// A list of transfers for Durable Object namespaces from a different Worker and class to a class defined in this Worker.
  final pulumi.Input<List<WorkerScriptMigrationsTransferredClass>?>?
  transferredClasses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletedClasses': ?deletedClasses,
      'newClasses': ?newClasses,
      'newSqliteClasses': ?newSqliteClasses,
      'newTag': ?newTag,
      'oldTag': ?oldTag,
      'renamedClasses':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerScriptMigrationsRenamedClass>,
            List<Map<String, dynamic>>
          >(
            renamedClasses,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerScriptMigrationsRenamedClass,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'steps':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerScriptMigrationsStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerScriptMigrationsStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transferredClasses':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerScriptMigrationsTransferredClass>,
            List<Map<String, dynamic>>
          >(
            transferredClasses,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerScriptMigrationsTransferredClass,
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
      newTag: pulumi.decodeOptionalInput(map['newTag'], pulumi.decodeString),
      oldTag: pulumi.decodeOptionalInput(map['oldTag'], pulumi.decodeString),
      renamedClasses: pulumi.decodeOptionalInput(
        map['renamedClasses'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerScriptMigrationsRenamedClass.fromMap,
        ),
      ),
      steps: pulumi.decodeOptionalInput(
        map['steps'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerScriptMigrationsStep.fromMap),
      ),
      transferredClasses: pulumi.decodeOptionalInput(
        map['transferredClasses'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerScriptMigrationsTransferredClass.fromMap,
        ),
      ),
    );
  }
}
