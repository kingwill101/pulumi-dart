// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loadtestservice_load_test_profile_mapping_args_doc}
/// The set of arguments for LoadTestProfileMapping.
/// {@endtemplate}
/// {@macro pulumi_loadtestservice_load_test_profile_mapping_args_doc}
class const LoadTestProfileMappingArgs({
  /// Mapped Azure Load Test resource Id.
  final pulumi.Input<String?>? azureLoadTestingResourceId,

  /// Load Test Profile Mapping name
  final pulumi.Input<String?>? loadTestProfileMappingName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// Mapped source resource Id.
  final pulumi.Input<String?>? sourceResourceId,

  /// Mapped Azure Load Test resource test-profile-id.
  final pulumi.Input<String?>? testProfileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLoadTestingResourceId': ?azureLoadTestingResourceId,
      'loadTestProfileMappingName': ?loadTestProfileMappingName,
      'resourceUri': resourceUri,
      'sourceResourceId': ?sourceResourceId,
      'testProfileId': ?testProfileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureLoadTestingResourceId: pulumi.decodeOptionalInput(
        map['azureLoadTestingResourceId'],
        pulumi.decodeString,
      ),
      loadTestProfileMappingName: pulumi.decodeOptionalInput(
        map['loadTestProfileMappingName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      testProfileId: pulumi.decodeOptionalInput(
        map['testProfileId'],
        pulumi.decodeString,
      ),
    );
  }
}
