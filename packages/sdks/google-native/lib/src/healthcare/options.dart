// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_config_healthcare_v1beta1.dart';
import 'options_primary_ids.dart';

/// Specifies additional options to apply to the base profile.
class const Options({
  /// Set Clean Descriptors Option.
  final pulumi.Input<Map<String, dynamic>?>? cleanDescriptors,

  /// Apply `Action.clean_image` to [`PixelData`](http://dicom.nema.org/medical/dicom/2018e/output/chtml/part06/chapter_6.html) as configured.
  final pulumi.Input<ImageConfigHealthcareV1beta1?>? cleanImage,

  /// Set `Action` for [`StudyInstanceUID`, `SeriesInstanceUID`, `SOPInstanceUID`, and `MediaStorageSOPInstanceUID`](http://dicom.nema.org/medical/dicom/2018e/output/chtml/part06/chapter_6.html).
  final pulumi.Input<OptionsPrimaryIds?>? primaryIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanDescriptors': ?cleanDescriptors,
      'cleanImage':
          ?pulumi.Input.mapOptionalInputValue<
            ImageConfigHealthcareV1beta1,
            Map<String, dynamic>
          >(cleanImage, (value) => value.toMap()),
      'primaryIds':
          ?pulumi.Input.mapOptionalInputValue<OptionsPrimaryIds, String>(
            primaryIds,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanDescriptors: pulumi.decodeOptionalInput(
        map['cleanDescriptors'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cleanImage: pulumi.decodeOptionalObjectInput(
        map['cleanImage'],
        ImageConfigHealthcareV1beta1.fromMap,
      ),
      primaryIds: pulumi.decodeEnumOptionalInput(
        map['primaryIds'],
        OptionsPrimaryIds.fromValue,
      ),
    );
  }
}
