// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterUpgradePolicy({
  /// Support type to use for the cluster. If the cluster is set to `EXTENDED`, it will enter extended support at the end of standard support. If the cluster is set to `STANDARD`, it will be automatically upgraded at the end of standard support. Valid values are `EXTENDED`, `STANDARD`
  final pulumi.Input<String?>? supportType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'supportType': ?supportType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportType: pulumi.decodeOptionalInput(
        map['supportType'],
        pulumi.decodeString,
      ),
    );
  }
}
