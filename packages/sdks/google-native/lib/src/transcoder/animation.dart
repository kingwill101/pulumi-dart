// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'animation_end.dart';
import 'animation_fade.dart';
import 'animation_static.dart';

/// Animation types.
class const Animation({
  /// End previous animation.
  final pulumi.Input<AnimationEnd?>? animationEnd,

  /// Display overlay object with fade animation.
  final pulumi.Input<AnimationFade?>? animationFade,

  /// Display static overlay object.
  final pulumi.Input<AnimationStatic?>? animationStatic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'animationEnd':
          ?pulumi.Input.mapOptionalInputValue<
            AnimationEnd,
            Map<String, dynamic>
          >(animationEnd, (value) => value.toMap()),
      'animationFade':
          ?pulumi.Input.mapOptionalInputValue<
            AnimationFade,
            Map<String, dynamic>
          >(animationFade, (value) => value.toMap()),
      'animationStatic':
          ?pulumi.Input.mapOptionalInputValue<
            AnimationStatic,
            Map<String, dynamic>
          >(animationStatic, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      animationEnd: pulumi.decodeOptionalObjectInput(
        map['animationEnd'],
        AnimationEnd.fromMap,
      ),
      animationFade: pulumi.decodeOptionalObjectInput(
        map['animationFade'],
        AnimationFade.fromMap,
      ),
      animationStatic: pulumi.decodeOptionalObjectInput(
        map['animationStatic'],
        AnimationStatic.fromMap,
      ),
    );
  }
}
