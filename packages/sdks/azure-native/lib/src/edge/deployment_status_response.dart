// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_status_response.dart';

/// Deployment Status
class const DeploymentStatusResponse({
  /// Indicates if Instance is deployed
  final pulumi.Input<int?>? deployed,

  /// The expected running job id
  final pulumi.Input<int?>? expectedRunningJobId,

  /// Deployment Generation
  final pulumi.Input<int?>? generation,

  /// The lastModified of the Status
  final pulumi.Input<String?>? lastModified,

  /// The running job id
  final pulumi.Input<int?>? runningJobId,

  /// Deployment status
  final pulumi.Input<String?>? status,

  /// Status details
  final pulumi.Input<String?>? statusDetails,

  /// Target resource statuses
  final pulumi.Input<List<TargetStatusResponse>?>? targetStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployed': ?deployed,
      'expectedRunningJobId': ?expectedRunningJobId,
      'generation': ?generation,
      'lastModified': ?lastModified,
      'runningJobId': ?runningJobId,
      'status': ?status,
      'statusDetails': ?statusDetails,
      'targetStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetStatusResponse>,
            List<Map<String, dynamic>>
          >(
            targetStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  TargetStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployed: pulumi.decodeOptionalInput(map['deployed'], pulumi.decodeInt),
      expectedRunningJobId: pulumi.decodeOptionalInput(
        map['expectedRunningJobId'],
        pulumi.decodeInt,
      ),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeInt,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      runningJobId: pulumi.decodeOptionalInput(
        map['runningJobId'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusDetails: pulumi.decodeOptionalInput(
        map['statusDetails'],
        pulumi.decodeString,
      ),
      targetStatuses: pulumi.decodeOptionalInput(
        map['targetStatuses'],
        (value) => pulumi.decodeObjectList(value, TargetStatusResponse.fromMap),
      ),
    );
  }
}
