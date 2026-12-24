// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureNodePoolManagement({
  /// Optional. Whether or not the nodes will be automatically repaired.
  final pulumi.Input<bool?>? autoRepair,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoRepair': ?autoRepair};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRepair: pulumi.decodeOptionalInput(
        map['autoRepair'],
        pulumi.decodeBool,
      ),
    );
  }
}
