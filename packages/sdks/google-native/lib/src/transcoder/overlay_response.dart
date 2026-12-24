// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'animation_response.dart';
import 'image_response.dart';

/// Overlay configuration.
class const OverlayResponse({
  /// List of animations. The list should be chronological, without any time overlap.
  required final pulumi.Input<List<AnimationResponse>> animations,

  /// Image overlay.
  required final pulumi.Input<ImageResponse> image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'animations':
          pulumi.Input.mapInputValue<
            List<AnimationResponse>,
            List<Map<String, dynamic>>
          >(
            animations,
            (value) =>
                pulumi.Input.encodeList<
                  AnimationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': pulumi.Input.mapInputValue<ImageResponse, Map<String, dynamic>>(
        image,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      animations: pulumi.decodeInput(
        map['animations'],
        (value) => pulumi.decodeObjectList(value, AnimationResponse.fromMap),
      ),
      image: pulumi.decodeObjectInput(map['image'], ImageResponse.fromMap),
    );
  }
}
