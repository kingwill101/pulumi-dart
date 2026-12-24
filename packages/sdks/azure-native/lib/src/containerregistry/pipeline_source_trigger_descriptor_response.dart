// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineSourceTriggerDescriptorResponse({
  /// The timestamp when the source update happened.
  final pulumi.Input<String?>? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'timestamp': ?timestamp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
