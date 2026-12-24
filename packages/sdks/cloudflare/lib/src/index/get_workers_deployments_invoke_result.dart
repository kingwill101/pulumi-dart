// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_deployments_result.dart';

/// Result data returned by getWorkersDeployments.
class const GetWorkersDeploymentsInvokeResult({
  /// Identifier.
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetWorkersDeploymentsResult>? results,

  /// Name of the script.
  final String? scriptName,

  /// Start of the deployment creation time range, inclusive.
  final String? since,

  /// End of the deployment creation time range, inclusive.
  final String? until,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkersDeploymentsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scriptName': ?scriptName,
      'since': ?since,
      'until': ?until,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkersDeploymentsResult.fromMap),
      ),
      scriptName: pulumi.decodeOptional(map['scriptName'], pulumi.decodeString),
      since: pulumi.decodeOptional(map['since'], pulumi.decodeString),
      until: pulumi.decodeOptional(map['until'], pulumi.decodeString),
    );
  }
}
