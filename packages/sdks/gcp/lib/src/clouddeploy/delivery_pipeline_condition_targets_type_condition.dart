// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeliveryPipelineConditionTargetsTypeCondition({
  /// Human readable error message.
  final pulumi.Input<String?>? errorDetails,

  /// True if the targets are all a comparable type. For example this is true if all targets are GKE clusters. This is false if some targets are Cloud Run targets and others are GKE clusters.
  final pulumi.Input<bool?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'errorDetails': ?errorDetails, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeOptionalInput(
        map['errorDetails'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeBool),
    );
  }
}
