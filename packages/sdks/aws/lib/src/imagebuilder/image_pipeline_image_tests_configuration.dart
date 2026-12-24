// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImagePipelineImageTestsConfiguration({
  /// Whether image tests are enabled. Defaults to `true`.
  final pulumi.Input<bool?>? imageTestsEnabled,

  /// Number of minutes before image tests time out. Valid values are between `60` and `1440`. Defaults to `720`.
  final pulumi.Input<int?>? timeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageTestsEnabled': ?imageTestsEnabled,
      'timeoutMinutes': ?timeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageTestsEnabled: pulumi.decodeOptionalInput(
        map['imageTestsEnabled'],
        pulumi.decodeBool,
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
