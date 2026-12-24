// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'animation_end_response.dart';
import 'animation_fade_response.dart';
import 'animation_static_response.dart';

/// Animation types.
class const AnimationResponse({
  /// End previous animation.
  required final pulumi.Input<AnimationEndResponse> animationEnd,

  /// Display overlay object with fade animation.
  required final pulumi.Input<AnimationFadeResponse> animationFade,

  /// Display static overlay object.
  required final pulumi.Input<AnimationStaticResponse> animationStatic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'animationEnd':
          pulumi.Input.mapInputValue<
            AnimationEndResponse,
            Map<String, dynamic>
          >(animationEnd, (value) => value.toMap()),
      'animationFade':
          pulumi.Input.mapInputValue<
            AnimationFadeResponse,
            Map<String, dynamic>
          >(animationFade, (value) => value.toMap()),
      'animationStatic':
          pulumi.Input.mapInputValue<
            AnimationStaticResponse,
            Map<String, dynamic>
          >(animationStatic, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      animationEnd: pulumi.decodeObjectInput(
        map['animationEnd'],
        AnimationEndResponse.fromMap,
      ),
      animationFade: pulumi.decodeObjectInput(
        map['animationFade'],
        AnimationFadeResponse.fromMap,
      ),
      animationStatic: pulumi.decodeObjectInput(
        map['animationStatic'],
        AnimationStaticResponse.fromMap,
      ),
    );
  }
}
