// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_descriptor_response.dart';

/// The image update trigger that caused a build.
class const ImageUpdateTriggerResponse({
  /// The unique ID of the trigger.
  final pulumi.Input<String?>? id,

  /// The list of image updates that caused the build.
  final pulumi.Input<List<ImageDescriptorResponse>?>? images,

  /// The timestamp when the image update happened.
  final pulumi.Input<String?>? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'images':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageDescriptorResponse>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<
                  ImageDescriptorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timestamp': ?timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      images: pulumi.decodeOptionalInput(
        map['images'],
        (value) =>
            pulumi.decodeObjectList(value, ImageDescriptorResponse.fromMap),
      ),
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
