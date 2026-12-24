// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_test_run_reachability_detail.dart';

/// Result data returned by getConnectivityTestRun.
class const GetConnectivityTestRunResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? project,

  /// Connectivity test reachability details.
  /// Structure is documented below.
  final List<GetConnectivityTestRunReachabilityDetail>? reachabilityDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'project': ?project,
      'reachabilityDetails': ?switch (reachabilityDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConnectivityTestRunReachabilityDetail,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      reachabilityDetails: pulumi.decodeOptional(
        map['reachabilityDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestRunReachabilityDetail.fromMap,
        ),
      ),
    );
  }
}
