// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_containeranalysis_v1beta1.dart';

/// PackageInfoOccurrence represents an SPDX Package Information section: https://spdx.github.io/spdx-spec/3-package-information/
class const PackageInfoOccurrenceContaineranalysisV1beta1({
  /// A place for the SPDX file creator to record any general comments about the package being described
  final pulumi.Input<String?>? comment,

  /// Provide the actual file name of the package, or path of the directory being treated as a package
  final pulumi.Input<String?>? filename,

  /// Uniquely identify any element in an SPDX document which may be referenced by other elements
  final pulumi.Input<String?>? id,

  /// package or alternative values, if the governing license cannot be determined
  final pulumi.Input<LicenseContaineranalysisV1beta1?>? licenseConcluded,

  /// Provide a place for the SPDX file creator to record any relevant background information or additional comments about the origin of the package
  final pulumi.Input<String?>? sourceInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'filename': ?filename,
      'id': ?id,
      'licenseConcluded':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(licenseConcluded, (value) => value.toMap()),
      'sourceInfo': ?sourceInfo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      licenseConcluded: pulumi.decodeOptionalObjectInput(
        map['licenseConcluded'],
        LicenseContaineranalysisV1beta1.fromMap,
      ),
      sourceInfo: pulumi.decodeOptionalInput(
        map['sourceInfo'],
        pulumi.decodeString,
      ),
    );
  }
}
