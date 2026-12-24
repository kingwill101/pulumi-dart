// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_response_containeranalysis_v1beta1.dart';

/// PackageInfoOccurrence represents an SPDX Package Information section: https://spdx.github.io/spdx-spec/3-package-information/
class const PackageInfoOccurrenceResponseContaineranalysisV1beta1({
  /// A place for the SPDX file creator to record any general comments about the package being described
  required final pulumi.Input<String> comment,

  /// Provide the actual file name of the package, or path of the directory being treated as a package
  required final pulumi.Input<String> filename,

  /// Provide a place for the SPDX file creator to record a web site that serves as the package's home page
  required final pulumi.Input<String> homePage,

  /// package or alternative values, if the governing license cannot be determined
  required final pulumi.Input<LicenseResponseContaineranalysisV1beta1>
  licenseConcluded,

  /// The type of package: OS, MAVEN, GO, GO_STDLIB, etc.
  required final pulumi.Input<String> packageType,

  /// Provide a place for the SPDX file creator to record any relevant background information or additional comments about the origin of the package
  required final pulumi.Input<String> sourceInfo,

  /// A short description of the package
  required final pulumi.Input<String> summaryDescription,

  /// Identify the full name of the package as given by the Package Originator
  required final pulumi.Input<String> title,

  /// Identify the version of the package
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'filename': filename,
      'homePage': homePage,
      'licenseConcluded':
          pulumi.Input.mapInputValue<
            LicenseResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(licenseConcluded, (value) => value.toMap()),
      'packageType': packageType,
      'sourceInfo': sourceInfo,
      'summaryDescription': summaryDescription,
      'title': title,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      filename: pulumi.decodeInput(map['filename'], pulumi.decodeString),
      homePage: pulumi.decodeInput(map['homePage'], pulumi.decodeString),
      licenseConcluded: pulumi.decodeObjectInput(
        map['licenseConcluded'],
        LicenseResponseContaineranalysisV1beta1.fromMap,
      ),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      sourceInfo: pulumi.decodeInput(map['sourceInfo'], pulumi.decodeString),
      summaryDescription: pulumi.decodeInput(
        map['summaryDescription'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
