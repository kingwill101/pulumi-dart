// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AwsNodePoolUpdateSettingsSurgeSettings({
  /// Optional. The maximum number of nodes that can be created beyond the current size of the node pool during the update process.
  final pulumi.Input<int?>? maxSurge,

  /// Optional. The maximum number of nodes that can be simultaneously unavailable during the update process. A node is considered unavailable if its status is not Ready.
  final pulumi.Input<int?>? maxUnavailable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxSurge': ?maxSurge,
      'maxUnavailable': ?maxUnavailable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxSurge: pulumi.decodeOptionalInput(map['maxSurge'], pulumi.decodeInt),
      maxUnavailable: pulumi.decodeOptionalInput(
        map['maxUnavailable'],
        pulumi.decodeInt,
      ),
    );
  }
}
