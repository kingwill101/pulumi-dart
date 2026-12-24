// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecorderRecordingGroupRecordingStrategy({
  final pulumi.Input<String?>? useOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'useOnly': ?useOnly};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useOnly: pulumi.decodeOptionalInput(map['useOnly'], pulumi.decodeString),
    );
  }
}
