// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamProcessorSettingsConnectedHome({
  /// What you want to detect in the video, such as people, packages, or pets. The current valid labels you can include in this list are: `PERSON`, `PET`, `PACKAGE`, and `ALL`.
  final pulumi.Input<List<String>?>? labels,

  /// Minimum confidence required to label an object in the video.
  final pulumi.Input<double?>? minConfidence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'minConfidence': ?minConfidence,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minConfidence: pulumi.decodeOptionalInput(
        map['minConfidence'],
        pulumi.decodeNumber,
      ),
    );
  }
}
