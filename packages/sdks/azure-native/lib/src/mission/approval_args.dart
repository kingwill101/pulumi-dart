// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'approver.dart';
import 'request_metadata.dart';

/// {@template pulumi_mission_approval_args_doc}
/// The set of arguments for Approval.
/// {@endtemplate}
/// {@macro pulumi_mission_approval_args_doc}
class const ApprovalArgs({
  /// The name of the approvals resource.
  final pulumi.Input<String?>? approvalName,

  /// List of approvers for the approval request
  final pulumi.Input<List<Approver>?>? approvers,

  /// Approval request creation time
  final pulumi.Input<String?>? createdAt,

  /// Parameter for optimizing query results
  final pulumi.Input<String?>? grandparentResourceId,

  /// Parameter for optimizing query results
  final pulumi.Input<String?>? parentResourceId,

  /// Request metadata for the approval request.
  required final pulumi.Input<RequestMetadata> requestMetadata,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// Approval request state change time, time at which approval request state changed from pending to approved or rejected.
  final pulumi.Input<String?>? stateChangedAt,

  /// Ticket ID for the approval request
  final pulumi.Input<String?>? ticketId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalName': ?approvalName,
      'approvers':
          ?pulumi.Input.mapOptionalInputValue<
            List<Approver>,
            List<Map<String, dynamic>>
          >(
            approvers,
            (value) => pulumi.Input.encodeList<Approver, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'createdAt': ?createdAt,
      'grandparentResourceId': ?grandparentResourceId,
      'parentResourceId': ?parentResourceId,
      'requestMetadata':
          pulumi.Input.mapInputValue<RequestMetadata, Map<String, dynamic>>(
            requestMetadata,
            (value) => value.toMap(),
          ),
      'resourceUri': resourceUri,
      'stateChangedAt': ?stateChangedAt,
      'ticketId': ?ticketId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalName: pulumi.decodeOptionalInput(
        map['approvalName'],
        pulumi.decodeString,
      ),
      approvers: pulumi.decodeOptionalInput(
        map['approvers'],
        (value) => pulumi.decodeObjectList(value, Approver.fromMap),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      grandparentResourceId: pulumi.decodeOptionalInput(
        map['grandparentResourceId'],
        pulumi.decodeString,
      ),
      parentResourceId: pulumi.decodeOptionalInput(
        map['parentResourceId'],
        pulumi.decodeString,
      ),
      requestMetadata: pulumi.decodeObjectInput(
        map['requestMetadata'],
        RequestMetadata.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      stateChangedAt: pulumi.decodeOptionalInput(
        map['stateChangedAt'],
        pulumi.decodeString,
      ),
      ticketId: pulumi.decodeOptionalInput(
        map['ticketId'],
        pulumi.decodeString,
      ),
    );
  }
}
