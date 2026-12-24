// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_config_overlay_animation_animation_fade_xy.dart';

class const JobTemplateConfigOverlayAnimationAnimationFade({
  /// The time to end the fade animation, in seconds.
  final pulumi.Input<String?>? endTimeOffset,

  /// Required. Type of fade animation: `FADE_IN` or `FADE_OUT`.
  /// The possible values are:
  /// * `FADE_TYPE_UNSPECIFIED`: The fade type is not specified.
  /// * `FADE_IN`: Fade the overlay object into view.
  /// * `FADE_OUT`: Fade the overlay object out of view.
  /// Possible values are: `FADE_TYPE_UNSPECIFIED`, `FADE_IN`, `FADE_OUT`.
  required final pulumi.Input<String> fadeType,

  /// The time to start the fade animation, in seconds.
  final pulumi.Input<String?>? startTimeOffset,

  /// Normalized coordinates based on output video resolution.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateConfigOverlayAnimationAnimationFadeXy?>? xy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeOffset': ?endTimeOffset,
      'fadeType': fadeType,
      'startTimeOffset': ?startTimeOffset,
      'xy':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateConfigOverlayAnimationAnimationFadeXy,
            Map<String, dynamic>
          >(xy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTimeOffset: pulumi.decodeOptionalInput(
        map['endTimeOffset'],
        pulumi.decodeString,
      ),
      fadeType: pulumi.decodeInput(map['fadeType'], pulumi.decodeString),
      startTimeOffset: pulumi.decodeOptionalInput(
        map['startTimeOffset'],
        pulumi.decodeString,
      ),
      xy: pulumi.decodeOptionalObjectInput(
        map['xy'],
        JobTemplateConfigOverlayAnimationAnimationFadeXy.fromMap,
      ),
    );
  }
}
