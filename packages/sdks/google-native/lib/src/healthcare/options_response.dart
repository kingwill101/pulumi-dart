// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_config_response_healthcare_v1beta1.dart';

/// Specifies additional options to apply to the base profile.
class const OptionsResponse({
  /// Set Clean Descriptors Option.
  required final pulumi.Input<Map<String, dynamic>> cleanDescriptors,

  /// Apply `Action.clean_image` to [`PixelData`](http://dicom.nema.org/medical/dicom/2018e/output/chtml/part06/chapter_6.html) as configured.
  required final pulumi.Input<ImageConfigResponseHealthcareV1beta1> cleanImage,

  /// Set `Action` for [`StudyInstanceUID`, `SeriesInstanceUID`, `SOPInstanceUID`, and `MediaStorageSOPInstanceUID`](http://dicom.nema.org/medical/dicom/2018e/output/chtml/part06/chapter_6.html).
  required final pulumi.Input<String> primaryIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanDescriptors': cleanDescriptors,
      'cleanImage':
          pulumi.Input.mapInputValue<
            ImageConfigResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(cleanImage, (value) => value.toMap()),
      'primaryIds': primaryIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanDescriptors: pulumi.decodeInput(
        map['cleanDescriptors'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cleanImage: pulumi.decodeObjectInput(
        map['cleanImage'],
        ImageConfigResponseHealthcareV1beta1.fromMap,
      ),
      primaryIds: pulumi.decodeInput(map['primaryIds'], pulumi.decodeString),
    );
  }
}
