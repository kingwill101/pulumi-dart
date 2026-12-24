// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loadtestservice_load_test_mapping_args_doc}
/// The set of arguments for LoadTestMapping.
/// {@endtemplate}
/// {@macro pulumi_loadtestservice_load_test_mapping_args_doc}
class const LoadTestMappingArgs({
  /// Mapped Azure Load Test resource Id.
  final pulumi.Input<String?>? azureLoadTestingResourceId,

  /// Load Test Mapping name
  final pulumi.Input<String?>? loadTestMappingName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// Mapped source resource Id.
  final pulumi.Input<String?>? sourceResourceId,

  /// Mapped Azure Load Test resource test-id.
  final pulumi.Input<String?>? testId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLoadTestingResourceId': ?azureLoadTestingResourceId,
      'loadTestMappingName': ?loadTestMappingName,
      'resourceUri': resourceUri,
      'sourceResourceId': ?sourceResourceId,
      'testId': ?testId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureLoadTestingResourceId: pulumi.decodeOptionalInput(
        map['azureLoadTestingResourceId'],
        pulumi.decodeString,
      ),
      loadTestMappingName: pulumi.decodeOptionalInput(
        map['loadTestMappingName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      testId: pulumi.decodeOptionalInput(map['testId'], pulumi.decodeString),
    );
  }
}
