// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Service level resource model
class const ServiceLevelResourceResponse({
  /// The arm id of the service level indicator resource
  required final pulumi.Input<String> serviceLevelIndicatorResourceId,

  /// The arm id of the service level object resource
  required final pulumi.Input<String> serviceLevelObjectiveResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceLevelIndicatorResourceId': serviceLevelIndicatorResourceId,
      'serviceLevelObjectiveResourceId': serviceLevelObjectiveResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceLevelIndicatorResourceId: pulumi.decodeInput(
        map['serviceLevelIndicatorResourceId'],
        pulumi.decodeString,
      ),
      serviceLevelObjectiveResourceId: pulumi.decodeInput(
        map['serviceLevelObjectiveResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
