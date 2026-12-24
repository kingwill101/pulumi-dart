// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_review_reviewer_response.dart';
import 'system_data_response.dart';

/// Access Review Instance.
class const AccessReviewInstanceResponse({
  /// This is the collection of backup reviewers.
  final pulumi.Input<List<AccessReviewReviewerResponse>?>? backupReviewers,

  /// The DateTime when the review instance is scheduled to end.
  final pulumi.Input<String?>? endDateTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  required final pulumi.Input<String> id,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// This is the collection of reviewers.
  final pulumi.Input<List<AccessReviewReviewerResponse>?>? reviewers,

  /// This field specifies the type of reviewers for a review. Usually for a review, reviewers are explicitly assigned. However, in some cases, the reviewers may not be assigned and instead be chosen dynamically. For example managers review or self review.
  required final pulumi.Input<String> reviewersType,

  /// The DateTime when the review instance is scheduled to be start.
  final pulumi.Input<String?>? startDateTime,

  /// This read-only field specifies the status of an access review instance.
  required final pulumi.Input<String> status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupReviewers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessReviewReviewerResponse>,
            List<Map<String, dynamic>>
          >(
            backupReviewers,
            (value) =>
                pulumi.Input.encodeList<
                  AccessReviewReviewerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endDateTime': ?endDateTime,
      'id': id,
      'name': name,
      'reviewers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessReviewReviewerResponse>,
            List<Map<String, dynamic>>
          >(
            reviewers,
            (value) =>
                pulumi.Input.encodeList<
                  AccessReviewReviewerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reviewersType': reviewersType,
      'startDateTime': ?startDateTime,
      'status': status,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupReviewers: pulumi.decodeOptionalInput(
        map['backupReviewers'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessReviewReviewerResponse.fromMap,
        ),
      ),
      endDateTime: pulumi.decodeOptionalInput(
        map['endDateTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      reviewers: pulumi.decodeOptionalInput(
        map['reviewers'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessReviewReviewerResponse.fromMap,
        ),
      ),
      reviewersType: pulumi.decodeInput(
        map['reviewersType'],
        pulumi.decodeString,
      ),
      startDateTime: pulumi.decodeOptionalInput(
        map['startDateTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
