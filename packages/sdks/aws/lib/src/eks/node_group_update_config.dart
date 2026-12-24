// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeGroupUpdateConfig({
  /// Desired max number of unavailable worker nodes during node group update.
  final pulumi.Input<int?>? maxUnavailable,

  /// Desired max percentage of unavailable worker nodes during node group update.
  final pulumi.Input<int?>? maxUnavailablePercentage,

  /// Strategy to use for updating the node group. Valid values: `MINIMAL` and `DEFAULT`.
  final pulumi.Input<String?>? updateStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxUnavailable': ?maxUnavailable,
      'maxUnavailablePercentage': ?maxUnavailablePercentage,
      'updateStrategy': ?updateStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxUnavailable: pulumi.decodeOptionalInput(
        map['maxUnavailable'],
        pulumi.decodeInt,
      ),
      maxUnavailablePercentage: pulumi.decodeOptionalInput(
        map['maxUnavailablePercentage'],
        pulumi.decodeInt,
      ),
      updateStrategy: pulumi.decodeOptionalInput(
        map['updateStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
