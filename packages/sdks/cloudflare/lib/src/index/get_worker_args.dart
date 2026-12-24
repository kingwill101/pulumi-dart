// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_filter.dart';

/// {@template pulumi_index_get_worker_get_worker_args_doc}
/// Arguments for getWorker.
/// {@endtemplate}
/// {@macro pulumi_index_get_worker_get_worker_args_doc}
class const GetWorkerArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetWorkerFilter?>? filter,

  /// Identifier for the Worker, which can be ID or name.
  final pulumi.Input<String?>? workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetWorkerFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'workerId': ?workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetWorkerFilter.fromMap,
      ),
      workerId: pulumi.decodeOptionalInput(
        map['workerId'],
        pulumi.decodeString,
      ),
    );
  }
}
