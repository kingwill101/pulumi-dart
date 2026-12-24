// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profile_diagnostics.dart';

/// DataflowProfile Resource properties
class DataflowProfileProperties {
  /// Spec defines the desired identities of NBC diagnostics settings.
  final pulumi.Input<ProfileDiagnostics?>? diagnostics;

  /// To manually scale the dataflow profile, specify the maximum number of instances you want to run.
  final pulumi.Input<int?>? instanceCount;

  /// Creates a new [DataflowProfileProperties].
  /// [diagnostics] Spec defines the desired identities of NBC diagnostics settings.
  /// [instanceCount] To manually scale the dataflow profile, specify the maximum number of instances you want to run.
  new({this.diagnostics, pulumi.Input<int?>? instanceCount})
    : instanceCount = instanceCount ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            ProfileDiagnostics,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'instanceCount': ?instanceCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        ProfileDiagnostics.fromMap,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
