// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loadtestservice_get_load_test_args_doc}
/// Arguments for getLoadTest.
/// {@endtemplate}
/// {@macro pulumi_loadtestservice_get_load_test_args_doc}
class const GetLoadTestArgs({
  /// Load Test name
  required final pulumi.Input<String> loadTestName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadTestName': loadTestName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadTestName: pulumi.decodeInput(
        map['loadTestName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
