// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profile_diagnostics_response.dart';

/// DataflowProfile Resource properties
class DataflowProfilePropertiesResponse {
  /// Spec defines the desired identities of NBC diagnostics settings.
  final pulumi.Input<ProfileDiagnosticsResponse?>? diagnostics;

  /// To manually scale the dataflow profile, specify the maximum number of instances you want to run.
  final pulumi.Input<int?>? instanceCount;

  /// The status of the last operation.
  final pulumi.Input<String> provisioningState;

  /// Creates a new [DataflowProfilePropertiesResponse].
  /// [diagnostics] Spec defines the desired identities of NBC diagnostics settings.
  /// [instanceCount] To manually scale the dataflow profile, specify the maximum number of instances you want to run.
  /// [provisioningState] The status of the last operation.
  new({
    this.diagnostics,
    pulumi.Input<int?>? instanceCount,
    required this.provisioningState,
  }) : instanceCount = instanceCount ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            ProfileDiagnosticsResponse,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'instanceCount': ?instanceCount,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        ProfileDiagnosticsResponse.fromMap,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
