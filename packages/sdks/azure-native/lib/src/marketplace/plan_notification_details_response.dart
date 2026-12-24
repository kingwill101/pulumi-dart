// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Plan notification details
class const PlanNotificationDetailsResponse({
  /// Gets or sets the plan display name
  final pulumi.Input<String?>? planDisplayName,

  /// Gets or sets the plan id
  final pulumi.Input<String?>? planId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'planDisplayName': ?planDisplayName,
      'planId': ?planId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      planDisplayName: pulumi.decodeOptionalInput(
        map['planDisplayName'],
        pulumi.decodeString,
      ),
      planId: pulumi.decodeOptionalInput(map['planId'], pulumi.decodeString),
    );
  }
}
