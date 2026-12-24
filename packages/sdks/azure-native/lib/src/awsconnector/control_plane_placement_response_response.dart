// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ControlPlanePlacementResponse
class const ControlPlanePlacementResponseResponse({
  /// &lt;p&gt;The name of the placement group for the Kubernetes control plane instances.&lt;/p&gt;
  final pulumi.Input<String?>? groupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupName': ?groupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
    );
  }
}
