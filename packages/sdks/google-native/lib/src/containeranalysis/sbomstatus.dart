// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sbomstatus_sbom_state.dart';

/// The status of an SBOM generation.
class const SBOMStatus({
  /// If there was an error generating an SBOM, this will indicate what that error was.
  final pulumi.Input<String?>? error,

  /// The progress of the SBOM generation.
  final pulumi.Input<SBOMStatusSbomState?>? sbomState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': ?error,
      'sbomState':
          ?pulumi.Input.mapOptionalInputValue<SBOMStatusSbomState, String>(
            sbomState,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      sbomState: pulumi.decodeEnumOptionalInput(
        map['sbomState'],
        SBOMStatusSbomState.fromValue,
      ),
    );
  }
}
