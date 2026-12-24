// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanagement_get_connectivity_test_run_get_connectivity_test_run_args_doc}
/// Arguments for getConnectivityTestRun.
/// {@endtemplate}
/// {@macro pulumi_networkmanagement_get_connectivity_test_run_get_connectivity_test_run_args_doc}
class const GetConnectivityTestRunArgs({
  /// Unique name for the connectivity test.
  ///
  ///
  /// - - -
  required final pulumi.Input<String> name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
