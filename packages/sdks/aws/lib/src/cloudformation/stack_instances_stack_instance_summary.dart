// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StackInstancesStackInstanceSummary({
  /// Account ID in which the instance is deployed.
  final pulumi.Input<String?>? accountId,

  /// Detailed status of the stack instance. Values include `PENDING`, `RUNNING`, `SUCCEEDED`, `FAILED`, `CANCELLED`, `INOPERABLE`, `SKIPPED_SUSPENDED_ACCOUNT`, `FAILED_IMPORT`.
  final pulumi.Input<String?>? detailedStatus,

  /// Status of the stack instance's actual configuration compared to the expected template and parameter configuration of the stack set to which it belongs. Values include `DRIFTED`, `IN_SYNC`, `UNKNOWN`, `NOT_CHECKED`.
  final pulumi.Input<String?>? driftStatus,

  /// Organization root ID or organizational unit (OU) IDs that you specified for `deploymentTargets`.
  final pulumi.Input<String?>? organizationalUnitId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the stack instance.
  final pulumi.Input<String?>? stackId,

  /// Name or unique ID of the stack set that the stack instance is associated with.
  final pulumi.Input<String?>? stackSetId,

  /// Status of the stack instance, in terms of its synchronization with its associated stack set. Values include `CURRENT`, `OUTDATED`, `INOPERABLE`.
  final pulumi.Input<String?>? status,

  /// Explanation for the specific status code assigned to this stack instance.
  final pulumi.Input<String?>? statusReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'detailedStatus': ?detailedStatus,
      'driftStatus': ?driftStatus,
      'organizationalUnitId': ?organizationalUnitId,
      'region': ?region,
      'stackId': ?stackId,
      'stackSetId': ?stackSetId,
      'status': ?status,
      'statusReason': ?statusReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      detailedStatus: pulumi.decodeOptionalInput(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      driftStatus: pulumi.decodeOptionalInput(
        map['driftStatus'],
        pulumi.decodeString,
      ),
      organizationalUnitId: pulumi.decodeOptionalInput(
        map['organizationalUnitId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      stackId: pulumi.decodeOptionalInput(map['stackId'], pulumi.decodeString),
      stackSetId: pulumi.decodeOptionalInput(
        map['stackSetId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
    );
  }
}
