// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagePipelineImageTestsConfiguration({
  /// Whether image tests are enabled.
  required final pulumi.Input<bool> imageTestsEnabled,

  /// Number of minutes before image tests time out.
  required final pulumi.Input<int> timeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageTestsEnabled': imageTestsEnabled,
      'timeoutMinutes': timeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageTestsEnabled: pulumi.decodeInput(
        map['imageTestsEnabled'],
        pulumi.decodeBool,
      ),
      timeoutMinutes: pulumi.decodeInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
