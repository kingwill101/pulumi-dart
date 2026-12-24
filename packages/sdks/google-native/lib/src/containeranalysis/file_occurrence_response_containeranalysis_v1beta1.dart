// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_response_containeranalysis_v1beta1.dart';

/// FileOccurrence represents an SPDX File Information section: https://spdx.github.io/spdx-spec/4-file-information/
class const FileOccurrenceResponseContaineranalysisV1beta1({
  /// This field provides a place for the SPDX data creator to record, at the file level, acknowledgements that may be needed to be communicated in some contexts
  required final pulumi.Input<List<String>> attributions,

  /// This field provides a place for the SPDX file creator to record any general comments about the file
  required final pulumi.Input<String> comment,

  /// This field provides a place for the SPDX file creator to record file contributors
  required final pulumi.Input<List<String>> contributors,

  /// Identify the copyright holder of the file, as well as any dates present
  required final pulumi.Input<String> copyright,

  /// This field contains the license information actually found in the file, if any
  required final pulumi.Input<List<String>> filesLicenseInfo,

  /// This field contains the license the SPDX file creator has concluded as governing the file or alternative values if the governing license cannot be determined
  required final pulumi.Input<LicenseResponseContaineranalysisV1beta1>
  licenseConcluded,

  /// This field provides a place for the SPDX file creator to record license notices or other such related notices found in the file
  required final pulumi.Input<String> notice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributions': attributions,
      'comment': comment,
      'contributors': contributors,
      'copyright': copyright,
      'filesLicenseInfo': filesLicenseInfo,
      'licenseConcluded':
          pulumi.Input.mapInputValue<
            LicenseResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(licenseConcluded, (value) => value.toMap()),
      'notice': notice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributions: pulumi.decodeInput(
        map['attributions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      contributors: pulumi.decodeInput(
        map['contributors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      copyright: pulumi.decodeInput(map['copyright'], pulumi.decodeString),
      filesLicenseInfo: pulumi.decodeInput(
        map['filesLicenseInfo'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      licenseConcluded: pulumi.decodeObjectInput(
        map['licenseConcluded'],
        LicenseResponseContaineranalysisV1beta1.fromMap,
      ),
      notice: pulumi.decodeInput(map['notice'], pulumi.decodeString),
    );
  }
}
