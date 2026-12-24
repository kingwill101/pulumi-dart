// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The note representing an SBOM reference.
class const SBOMReferenceNoteResponseContaineranalysisV1alpha1({
  /// The format that SBOM takes. E.g. may be spdx, cyclonedx, etc...
  required final pulumi.Input<String> format,

  /// The version of the format that the SBOM takes. E.g. if the format is spdx, the version may be 2.3.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'format': format, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
