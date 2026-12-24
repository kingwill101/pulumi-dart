// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterOutpostConfigControlPlanePlacement({
  /// Name of the placement group for the Kubernetes control plane instances. This setting can't be changed after cluster creation.
  final pulumi.Input<String?>? groupName,

  /// Placement group spread level for control plane instances. Valid values: `host`, `rack`.
  final pulumi.Input<String?>? spreadLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': ?groupName,
      'spreadLevel': ?spreadLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      spreadLevel: pulumi.decodeOptionalInput(
        map['spreadLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
