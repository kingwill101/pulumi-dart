// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies if Scheduled Events should be auto-approved when all instances are down.
class const AllInstancesDownResponse({
  /// Specifies if Scheduled Events should be auto-approved when all instances are down. Its default value is true.
  final pulumi.Input<bool?>? automaticallyApprove,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'automaticallyApprove': ?automaticallyApprove};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticallyApprove: pulumi.decodeOptionalInput(
        map['automaticallyApprove'],
        pulumi.decodeBool,
      ),
    );
  }
}
