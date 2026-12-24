// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of an SBOM generation.
class const SBOMStatusResponseContaineranalysisV1alpha1({
  /// If there was an error generating an SBOM, this will indicate what that error was.
  required final pulumi.Input<String> error,

  /// The progress of the SBOM generation.
  required final pulumi.Input<String> sbomState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'error': error, 'sbomState': sbomState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeInput(map['error'], pulumi.decodeString),
      sbomState: pulumi.decodeInput(map['sbomState'], pulumi.decodeString),
    );
  }
}
