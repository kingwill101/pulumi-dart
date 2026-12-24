// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanagement_get_connectivity_tests_get_connectivity_tests_args_doc}
/// Arguments for getConnectivityTests.
/// {@endtemplate}
/// {@macro pulumi_networkmanagement_get_connectivity_tests_get_connectivity_tests_args_doc}
class const GetConnectivityTestsArgs({
  /// Lists the ConnectivityTests that match the [filter expression](https://cloud.google.com/network-intelligence-center/docs/reference/networkmanagement/rest/v1/projects.locations.global.connectivityTests/list#query-parameters). A filter expression filters the resources listed in the response.
  final pulumi.Input<String?>? filter,

  /// The ID of the project.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filter': ?filter, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
