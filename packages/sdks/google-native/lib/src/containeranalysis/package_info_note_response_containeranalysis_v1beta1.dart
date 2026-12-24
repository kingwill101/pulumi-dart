// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_ref_response_containeranalysis_v1beta1.dart';
import 'license_response_containeranalysis_v1beta1.dart';

/// PackageInfoNote represents an SPDX Package Information section: https://spdx.github.io/spdx-spec/3-package-information/
class const PackageInfoNoteResponseContaineranalysisV1beta1({
  /// Indicates whether the file content of this package has been available for or subjected to analysis when creating the SPDX document
  required final pulumi.Input<bool> analyzed,

  /// A place for the SPDX data creator to record, at the package level, acknowledgements that may be needed to be communicated in some contexts
  required final pulumi.Input<String> attribution,

  /// Provide an independently reproducible mechanism that permits unique identification of a specific package that correlates to the data in this SPDX file
  required final pulumi.Input<String> checksum,

  /// Identify the copyright holders of the package, as well as any dates present
  required final pulumi.Input<String> copyright,

  /// A more detailed description of the package
  required final pulumi.Input<String> detailedDescription,

  /// This section identifies the download Universal Resource Locator (URL), or a specific location within a version control system (VCS) for the package at the time that the SPDX file was created
  required final pulumi.Input<String> downloadLocation,

  /// ExternalRef
  required final pulumi.Input<List<ExternalRefResponseContaineranalysisV1beta1>>
  externalRefs,

  /// Contain the license the SPDX file creator has concluded as governing the This field is to contain a list of all licenses found in the package. The relationship between licenses (i.e., conjunctive, disjunctive) is not specified in this field – it is simply a listing of all licenses found
  required final pulumi.Input<List<String>> filesLicenseInfo,

  /// Provide a place for the SPDX file creator to record a web site that serves as the package's home page
  required final pulumi.Input<String> homePage,

  /// List the licenses that have been declared by the authors of the package
  required final pulumi.Input<LicenseResponseContaineranalysisV1beta1>
  licenseDeclared,

  /// If the package identified in the SPDX file originated from a different person or organization than identified as Package Supplier, this field identifies from where or whom the package originally came
  required final pulumi.Input<String> originator,

  /// The type of package: OS, MAVEN, GO, GO_STDLIB, etc.
  required final pulumi.Input<String> packageType,

  /// A short description of the package
  required final pulumi.Input<String> summaryDescription,

  /// Identify the actual distribution source for the package/directory identified in the SPDX file
  required final pulumi.Input<String> supplier,

  /// Identify the full name of the package as given by the Package Originator
  required final pulumi.Input<String> title,

  /// This field provides an independently reproducible mechanism identifying specific contents of a package based on the actual files (except the SPDX file itself, if it is included in the package) that make up each package and that correlates to the data in this SPDX file
  required final pulumi.Input<String> verificationCode,

  /// Identify the version of the package
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyzed': analyzed,
      'attribution': attribution,
      'checksum': checksum,
      'copyright': copyright,
      'detailedDescription': detailedDescription,
      'downloadLocation': downloadLocation,
      'externalRefs':
          pulumi.Input.mapInputValue<
            List<ExternalRefResponseContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            externalRefs,
            (value) =>
                pulumi.Input.encodeList<
                  ExternalRefResponseContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filesLicenseInfo': filesLicenseInfo,
      'homePage': homePage,
      'licenseDeclared':
          pulumi.Input.mapInputValue<
            LicenseResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(licenseDeclared, (value) => value.toMap()),
      'originator': originator,
      'packageType': packageType,
      'summaryDescription': summaryDescription,
      'supplier': supplier,
      'title': title,
      'verificationCode': verificationCode,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyzed: pulumi.decodeInput(map['analyzed'], pulumi.decodeBool),
      attribution: pulumi.decodeInput(map['attribution'], pulumi.decodeString),
      checksum: pulumi.decodeInput(map['checksum'], pulumi.decodeString),
      copyright: pulumi.decodeInput(map['copyright'], pulumi.decodeString),
      detailedDescription: pulumi.decodeInput(
        map['detailedDescription'],
        pulumi.decodeString,
      ),
      downloadLocation: pulumi.decodeInput(
        map['downloadLocation'],
        pulumi.decodeString,
      ),
      externalRefs: pulumi.decodeInput(
        map['externalRefs'],
        (value) => pulumi.decodeObjectList(
          value,
          ExternalRefResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
      filesLicenseInfo: pulumi.decodeInput(
        map['filesLicenseInfo'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      homePage: pulumi.decodeInput(map['homePage'], pulumi.decodeString),
      licenseDeclared: pulumi.decodeObjectInput(
        map['licenseDeclared'],
        LicenseResponseContaineranalysisV1beta1.fromMap,
      ),
      originator: pulumi.decodeInput(map['originator'], pulumi.decodeString),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      summaryDescription: pulumi.decodeInput(
        map['summaryDescription'],
        pulumi.decodeString,
      ),
      supplier: pulumi.decodeInput(map['supplier'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      verificationCode: pulumi.decodeInput(
        map['verificationCode'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
