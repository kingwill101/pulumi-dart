// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigLifecycleConfig({
  /// The time when cluster will be auto-deleted (see JSON representation of [JSON Mapping - Language Guide (proto 3)](https://developers.google.com/protocol-buffers/docs/proto3#json)).
  final pulumi.Input<String?>? autoDeleteTime,

  /// The lifetime duration of cluster. The cluster will be auto-deleted at the end of this period. Minimum value is 10 minutes; maximum value is 14 days (see JSON representation of [JSON Mapping - Language Guide (proto 3)](https://developers.google.com/protocol-buffers/docs/proto3#json)).
  final pulumi.Input<String?>? autoDeleteTtl,

  /// The duration to keep the cluster alive while idling (when no jobs are running). Passing this threshold will cause the cluster to be deleted. Minimum value is 5 minutes; maximum value is 14 days (see JSON representation of [JSON Mapping - Language Guide (proto 3)](https://developers.google.com/protocol-buffers/docs/proto3#json).
  final pulumi.Input<String?>? idleDeleteTtl,

  /// Output only. The time when cluster became idle (most recent job finished) and became eligible for deletion due to idleness (see JSON representation of [JSON Mapping - Language Guide (proto 3)](https://developers.google.com/protocol-buffers/docs/proto3#json)).
  final pulumi.Input<String?>? idleStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteTime': ?autoDeleteTime,
      'autoDeleteTtl': ?autoDeleteTtl,
      'idleDeleteTtl': ?idleDeleteTtl,
      'idleStartTime': ?idleStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeleteTime: pulumi.decodeOptionalInput(
        map['autoDeleteTime'],
        pulumi.decodeString,
      ),
      autoDeleteTtl: pulumi.decodeOptionalInput(
        map['autoDeleteTtl'],
        pulumi.decodeString,
      ),
      idleDeleteTtl: pulumi.decodeOptionalInput(
        map['idleDeleteTtl'],
        pulumi.decodeString,
      ),
      idleStartTime: pulumi.decodeOptionalInput(
        map['idleStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
