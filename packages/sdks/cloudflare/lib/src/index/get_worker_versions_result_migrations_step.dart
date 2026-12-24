// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_versions_result_migrations_step_renamed_class.dart';
import 'get_worker_versions_result_migrations_step_transferred_class.dart';

class const GetWorkerVersionsResultMigrationsStep({
  /// A list of classes to delete Durable Object namespaces from.
  required final pulumi.Input<List<String>> deletedClasses,

  /// A list of classes to create Durable Object namespaces from.
  required final pulumi.Input<List<String>> newClasses,

  /// A list of classes to create Durable Object namespaces with SQLite from.
  required final pulumi.Input<List<String>> newSqliteClasses,

  /// A list of classes with Durable Object namespaces that were renamed.
  required final pulumi.Input<
    List<GetWorkerVersionsResultMigrationsStepRenamedClass>
  >
  renamedClasses,

  /// A list of transfers for Durable Object namespaces from a different Worker and class to a class defined in this Worker.
  required final pulumi.Input<
    List<GetWorkerVersionsResultMigrationsStepTransferredClass>
  >
  transferredClasses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletedClasses': deletedClasses,
      'newClasses': newClasses,
      'newSqliteClasses': newSqliteClasses,
      'renamedClasses':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultMigrationsStepRenamedClass>,
            List<Map<String, dynamic>>
          >(
            renamedClasses,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultMigrationsStepRenamedClass,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transferredClasses':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultMigrationsStepTransferredClass>,
            List<Map<String, dynamic>>
          >(
            transferredClasses,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultMigrationsStepTransferredClass,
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
      renamedClasses: pulumi.decodeInput(
        map['renamedClasses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultMigrationsStepRenamedClass.fromMap,
        ),
      ),
      transferredClasses: pulumi.decodeInput(
        map['transferredClasses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultMigrationsStepTransferredClass.fromMap,
        ),
      ),
    );
  }
}
