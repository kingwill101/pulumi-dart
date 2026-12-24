// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loadtestservice_get_load_test_mapping_args_doc}
/// Arguments for getLoadTestMapping.
/// {@endtemplate}
/// {@macro pulumi_loadtestservice_get_load_test_mapping_args_doc}
class const GetLoadTestMappingArgs({
  /// Load Test Mapping name
  required final pulumi.Input<String> loadTestMappingName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadTestMappingName': loadTestMappingName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadTestMappingName: pulumi.decodeInput(
        map['loadTestMappingName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
