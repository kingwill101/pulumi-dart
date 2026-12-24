// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The vm resource properties that is currently being monitored by the Elastic monitor resource.
class const VMResourcesResponse({
  /// The ARM id of the VM resource.
  final pulumi.Input<String?>? vmResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vmResourceId': ?vmResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vmResourceId: pulumi.decodeOptionalInput(
        map['vmResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
