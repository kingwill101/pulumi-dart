// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'animation.dart';
import 'image.dart';

/// Overlay configuration.
class const Overlay({
  /// List of animations. The list should be chronological, without any time overlap.
  final pulumi.Input<List<Animation>?>? animations,

  /// Image overlay.
  final pulumi.Input<Image?>? image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'animations':
          ?pulumi.Input.mapOptionalInputValue<
            List<Animation>,
            List<Map<String, dynamic>>
          >(
            animations,
            (value) => pulumi.Input.encodeList<Animation, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'image': ?pulumi.Input.mapOptionalInputValue<Image, Map<String, dynamic>>(
        image,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      animations: pulumi.decodeOptionalInput(
        map['animations'],
        (value) => pulumi.decodeObjectList(value, Animation.fromMap),
      ),
      image: pulumi.decodeOptionalObjectInput(map['image'], Image.fromMap),
    );
  }
}
