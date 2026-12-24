// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_config_overlay_animation_animation_fade.dart';

class const JobConfigOverlayAnimation({
  /// Display overlay object with fade animation.
  /// Structure is documented below.
  final pulumi.Input<JobConfigOverlayAnimationAnimationFade?>? animationFade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'animationFade':
          ?pulumi.Input.mapOptionalInputValue<
            JobConfigOverlayAnimationAnimationFade,
            Map<String, dynamic>
          >(animationFade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      animationFade: pulumi.decodeOptionalObjectInput(
        map['animationFade'],
        JobConfigOverlayAnimationAnimationFade.fromMap,
      ),
    );
  }
}
