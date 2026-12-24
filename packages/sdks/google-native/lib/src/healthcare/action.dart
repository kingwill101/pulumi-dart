// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_config_healthcare_v1beta1.dart';

/// Specifies a selection of tags and an `Action` to apply to each one.
class const Action({
  /// Inspect image and transform sensitive burnt-in text. Doesn't apply to elements nested in a sequence, which revert to `Keep`. Supported [tags](http://dicom.nema.org/medical/dicom/2018e/output/chtml/part06/chapter_6.html): PixelData
  final pulumi.Input<ImageConfigHealthcareV1beta1?>? cleanImageTag,

  /// Inspect text and transform sensitive text. Configurable via TextConfig. Supported Value Representations: AE, LO, LT, PN, SH, ST, UC, UT, DA, DT, AS
  final pulumi.Input<Map<String, dynamic>?>? cleanTextTag,

  /// Delete tag.
  final pulumi.Input<Map<String, dynamic>?>? deleteTag,

  /// Keep tag unchanged.
  final pulumi.Input<Map<String, dynamic>?>? keepTag,

  /// Select all tags with the listed tag IDs, names, or Value Representations (VRs). Examples: ID: "00100010" Keyword: "PatientName" VR: "PN"
  final pulumi.Input<List<String>?>? queries,

  /// Recursively apply DICOM de-id to tags nested in a sequence. Supported [Value Representation] (http://dicom.nema.org/medical/dicom/2018e/output/chtml/part05/sect_6.2.html#table_6.2-1): SQ
  final pulumi.Input<Map<String, dynamic>?>? recurseTag,

  /// Replace UID with a new generated UID. Supported [Value Representation] (http://dicom.nema.org/medical/dicom/2018e/output/chtml/part05/sect_6.2.html#table_6.2-1): UI
  final pulumi.Input<Map<String, dynamic>?>? regenUidTag,

  /// Replace with empty tag.
  final pulumi.Input<Map<String, dynamic>?>? removeTag,

  /// Reset tag to a placeholder value.
  final pulumi.Input<Map<String, dynamic>?>? resetTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanImageTag':
          ?pulumi.Input.mapOptionalInputValue<
            ImageConfigHealthcareV1beta1,
            Map<String, dynamic>
          >(cleanImageTag, (value) => value.toMap()),
      'cleanTextTag': ?cleanTextTag,
      'deleteTag': ?deleteTag,
      'keepTag': ?keepTag,
      'queries': ?queries,
      'recurseTag': ?recurseTag,
      'regenUidTag': ?regenUidTag,
      'removeTag': ?removeTag,
      'resetTag': ?resetTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanImageTag: pulumi.decodeOptionalObjectInput(
        map['cleanImageTag'],
        ImageConfigHealthcareV1beta1.fromMap,
      ),
      cleanTextTag: pulumi.decodeOptionalInput(
        map['cleanTextTag'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      deleteTag: pulumi.decodeOptionalInput(
        map['deleteTag'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      keepTag: pulumi.decodeOptionalInput(
        map['keepTag'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      queries: pulumi.decodeOptionalInput(
        map['queries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recurseTag: pulumi.decodeOptionalInput(
        map['recurseTag'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      regenUidTag: pulumi.decodeOptionalInput(
        map['regenUidTag'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      removeTag: pulumi.decodeOptionalInput(
        map['removeTag'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      resetTag: pulumi.decodeOptionalInput(
        map['resetTag'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
