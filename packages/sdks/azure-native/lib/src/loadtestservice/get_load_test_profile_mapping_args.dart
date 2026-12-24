// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loadtestservice_get_load_test_profile_mapping_args_doc}
/// Arguments for getLoadTestProfileMapping.
/// {@endtemplate}
/// {@macro pulumi_loadtestservice_get_load_test_profile_mapping_args_doc}
class const GetLoadTestProfileMappingArgs({
  /// Load Test Profile Mapping name
  required final pulumi.Input<String> loadTestProfileMappingName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadTestProfileMappingName': loadTestProfileMappingName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadTestProfileMappingName: pulumi.decodeInput(
        map['loadTestProfileMappingName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
