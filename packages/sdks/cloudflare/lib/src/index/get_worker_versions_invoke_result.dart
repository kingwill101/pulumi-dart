// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_versions_result.dart';

/// Result data returned by getWorkerVersions.
class const GetWorkerVersionsInvokeResult({
  /// Identifier.
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetWorkerVersionsResult>? results,

  /// Identifier for the Worker, which can be ID or name.
  final String? workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerVersionsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'workerId': ?workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerVersionsResult.fromMap),
      ),
      workerId: pulumi.decodeOptional(map['workerId'], pulumi.decodeString),
    );
  }
}
