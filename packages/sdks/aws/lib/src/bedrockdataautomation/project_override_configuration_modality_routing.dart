// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectOverrideConfigurationModalityRouting({
  /// Modality to process JPEG files as.
  final pulumi.Input<String?>? jpeg,

  /// Modality to process MOV files as.
  final pulumi.Input<String?>? mov,

  /// Modality to process MP4 files as.
  final pulumi.Input<String?>? mp4,

  /// Modality to process PNG files as.
  final pulumi.Input<String?>? png,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jpeg': ?jpeg,
      'mov': ?mov,
      'mp4': ?mp4,
      'png': ?png,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jpeg: pulumi.decodeOptionalInput(map['jpeg'], pulumi.decodeString),
      mov: pulumi.decodeOptionalInput(map['mov'], pulumi.decodeString),
      mp4: pulumi.decodeOptionalInput(map['mp4'], pulumi.decodeString),
      png: pulumi.decodeOptionalInput(map['png'], pulumi.decodeString),
    );
  }
}
