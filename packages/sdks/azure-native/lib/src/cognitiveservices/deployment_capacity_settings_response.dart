// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Internal use only.
class const DeploymentCapacitySettingsResponse({
  /// The designated capacity.
  final pulumi.Input<int?>? designatedCapacity,

  /// The priority of this capacity setting.
  final pulumi.Input<int?>? priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'designatedCapacity': ?designatedCapacity,
      'priority': ?priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      designatedCapacity: pulumi.decodeOptionalInput(
        map['designatedCapacity'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
    );
  }
}
