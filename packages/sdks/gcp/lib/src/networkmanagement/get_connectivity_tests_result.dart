// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_tests_connectivity_test.dart';

/// Result data returned by getConnectivityTests.
class const GetConnectivityTestsResult({
  /// A list of connectivity tests in the selected project matching the filter. Structure is defined below.
  final List<GetConnectivityTestsConnectivityTest>? connectivityTests,
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ID of the project in which the resource belongs.
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectivityTests': ?switch (connectivityTests) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConnectivityTestsConnectivityTest,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filter': ?filter,
      'id': ?id,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectivityTests: pulumi.decodeOptional(
        map['connectivityTests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestsConnectivityTest.fromMap,
        ),
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
