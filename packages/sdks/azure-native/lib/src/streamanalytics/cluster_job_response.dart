// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A streaming job.
class const ClusterJobResponse({
  /// Resource ID of the streaming job.
  required final pulumi.Input<String> id,

  /// The current execution state of the streaming job.
  required final pulumi.Input<String> jobState,

  /// The number of streaming units that are used by the streaming job.
  required final pulumi.Input<int> streamingUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'jobState': jobState,
      'streamingUnits': streamingUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      jobState: pulumi.decodeInput(map['jobState'], pulumi.decodeString),
      streamingUnits: pulumi.decodeInput(
        map['streamingUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
