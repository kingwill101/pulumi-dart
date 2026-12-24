// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TargetsTypeCondition contains information on whether the Targets defined in the Delivery Pipeline are of the same type.
class const TargetsTypeConditionResponse({
  /// Human readable error message.
  required final pulumi.Input<String> errorDetails,

  /// True if the targets are all a comparable type. For example this is true if all targets are GKE clusters. This is false if some targets are Cloud Run targets and others are GKE clusters.
  required final pulumi.Input<bool> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'errorDetails': errorDetails, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeInput(
        map['errorDetails'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeBool),
    );
  }
}
