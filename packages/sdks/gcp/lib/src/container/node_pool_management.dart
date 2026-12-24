// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodePoolManagement({
  /// Whether the nodes will be automatically repaired. Enabled by default.
  final pulumi.Input<bool?>? autoRepair,

  /// Whether the nodes will be automatically upgraded. Enabled by default.
  final pulumi.Input<bool?>? autoUpgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRepair': ?autoRepair,
      'autoUpgrade': ?autoUpgrade,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRepair: pulumi.decodeOptionalInput(
        map['autoRepair'],
        pulumi.decodeBool,
      ),
      autoUpgrade: pulumi.decodeOptionalInput(
        map['autoUpgrade'],
        pulumi.decodeBool,
      ),
    );
  }
}
