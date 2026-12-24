// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sbomstatus_sbom_state_containeranalysis_v1beta1.dart';

/// The status of an SBOM generation.
class const SBOMStatusContaineranalysisV1beta1({
  /// If there was an error generating an SBOM, this will indicate what that error was.
  final pulumi.Input<String?>? error,

  /// The progress of the SBOM generation.
  final pulumi.Input<SBOMStatusSbomStateContaineranalysisV1beta1?>? sbomState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': ?error,
      'sbomState':
          ?pulumi.Input.mapOptionalInputValue<
            SBOMStatusSbomStateContaineranalysisV1beta1,
            String
          >(sbomState, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      sbomState: pulumi.decodeEnumOptionalInput(
        map['sbomState'],
        SBOMStatusSbomStateContaineranalysisV1beta1.fromValue,
      ),
    );
  }
}
