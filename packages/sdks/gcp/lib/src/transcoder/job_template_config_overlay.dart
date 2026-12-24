// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_config_overlay_animation.dart';
import 'job_template_config_overlay_image.dart';

class const JobTemplateConfigOverlay({
  /// List of animations. The list should be chronological, without any time overlap.
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateConfigOverlayAnimation>?>? animations,

  /// Image overlay.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateConfigOverlayImage?>? image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'animations':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateConfigOverlayAnimation>,
            List<Map<String, dynamic>>
          >(
            animations,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateConfigOverlayAnimation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateConfigOverlayImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      animations: pulumi.decodeOptionalInput(
        map['animations'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateConfigOverlayAnimation.fromMap,
        ),
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        JobTemplateConfigOverlayImage.fromMap,
      ),
    );
  }
}
