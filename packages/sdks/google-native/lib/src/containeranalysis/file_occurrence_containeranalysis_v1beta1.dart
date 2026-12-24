// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_containeranalysis_v1beta1.dart';

/// FileOccurrence represents an SPDX File Information section: https://spdx.github.io/spdx-spec/4-file-information/
class const FileOccurrenceContaineranalysisV1beta1({
  /// This field provides a place for the SPDX data creator to record, at the file level, acknowledgements that may be needed to be communicated in some contexts
  final pulumi.Input<List<String>?>? attributions,

  /// This field provides a place for the SPDX file creator to record any general comments about the file
  final pulumi.Input<String?>? comment,

  /// This field provides a place for the SPDX file creator to record file contributors
  final pulumi.Input<List<String>?>? contributors,

  /// Identify the copyright holder of the file, as well as any dates present
  final pulumi.Input<String?>? copyright,

  /// This field contains the license information actually found in the file, if any
  final pulumi.Input<List<String>?>? filesLicenseInfo,

  /// Uniquely identify any element in an SPDX document which may be referenced by other elements
  final pulumi.Input<String?>? id,

  /// This field contains the license the SPDX file creator has concluded as governing the file or alternative values if the governing license cannot be determined
  final pulumi.Input<LicenseContaineranalysisV1beta1?>? licenseConcluded,

  /// This field provides a place for the SPDX file creator to record license notices or other such related notices found in the file
  final pulumi.Input<String?>? notice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributions': ?attributions,
      'comment': ?comment,
      'contributors': ?contributors,
      'copyright': ?copyright,
      'filesLicenseInfo': ?filesLicenseInfo,
      'id': ?id,
      'licenseConcluded':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(licenseConcluded, (value) => value.toMap()),
      'notice': ?notice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributions: pulumi.decodeOptionalInput(
        map['attributions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      contributors: pulumi.decodeOptionalInput(
        map['contributors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      copyright: pulumi.decodeOptionalInput(
        map['copyright'],
        pulumi.decodeString,
      ),
      filesLicenseInfo: pulumi.decodeOptionalInput(
        map['filesLicenseInfo'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      licenseConcluded: pulumi.decodeOptionalObjectInput(
        map['licenseConcluded'],
        LicenseContaineranalysisV1beta1.fromMap,
      ),
      notice: pulumi.decodeOptionalInput(map['notice'], pulumi.decodeString),
    );
  }
}
