// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_versions_result_migrations_renamed_class.dart';
import 'get_worker_versions_result_migrations_step.dart';
import 'get_worker_versions_result_migrations_transferred_class.dart';

class const GetWorkerVersionsResultMigrations({
  /// A list of classes to delete Durable Object namespaces from.
  required final pulumi.Input<List<String>> deletedClasses,

  /// A list of classes to create Durable Object namespaces from.
  required final pulumi.Input<List<String>> newClasses,

  /// A list of classes to create Durable Object namespaces with SQLite from.
  required final pulumi.Input<List<String>> newSqliteClasses,

  /// Tag to set as the latest migration tag.
  required final pulumi.Input<String> newTag,

  /// Tag used to verify against the latest migration tag for this Worker. If they don't match, the upload is rejected.
  required final pulumi.Input<String> oldTag,

  /// A list of classes with Durable Object namespaces that were renamed.
  required final pulumi.Input<
    List<GetWorkerVersionsResultMigrationsRenamedClass>
  >
  renamedClasses,

  /// Migrations to apply in order.
  required final pulumi.Input<List<GetWorkerVersionsResultMigrationsStep>>
  steps,

  /// A list of transfers for Durable Object namespaces from a different Worker and class to a class defined in this Worker.
  required final pulumi.Input<
    List<GetWorkerVersionsResultMigrationsTransferredClass>
  >
  transferredClasses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletedClasses': deletedClasses,
      'newClasses': newClasses,
      'newSqliteClasses': newSqliteClasses,
      'newTag': newTag,
      'oldTag': oldTag,
      'renamedClasses':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultMigrationsRenamedClass>,
            List<Map<String, dynamic>>
          >(
            renamedClasses,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultMigrationsRenamedClass,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'steps':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultMigrationsStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultMigrationsStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transferredClasses':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultMigrationsTransferredClass>,
            List<Map<String, dynamic>>
          >(
            transferredClasses,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultMigrationsTransferredClass,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletedClasses: pulumi.decodeInput(
        map['deletedClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      newClasses: pulumi.decodeInput(
        map['newClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      newSqliteClasses: pulumi.decodeInput(
        map['newSqliteClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      newTag: pulumi.decodeInput(map['newTag'], pulumi.decodeString),
      oldTag: pulumi.decodeInput(map['oldTag'], pulumi.decodeString),
      renamedClasses: pulumi.decodeInput(
        map['renamedClasses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultMigrationsRenamedClass.fromMap,
        ),
      ),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultMigrationsStep.fromMap,
        ),
      ),
      transferredClasses: pulumi.decodeInput(
        map['transferredClasses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultMigrationsTransferredClass.fromMap,
        ),
      ),
    );
  }
}
