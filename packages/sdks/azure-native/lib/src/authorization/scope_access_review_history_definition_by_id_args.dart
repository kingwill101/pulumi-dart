// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_review_history_instance.dart';
import 'access_review_recurrence_range.dart';
import 'access_review_scope.dart';

/// {@template pulumi_authorization_scope_access_review_history_definition_by_id_args_doc}
/// The set of arguments for ScopeAccessReviewHistoryDefinitionById.
/// {@endtemplate}
/// {@macro pulumi_authorization_scope_access_review_history_definition_by_id_args_doc}
class const ScopeAccessReviewHistoryDefinitionByIdArgs({
  /// Collection of review decisions which the history data should be filtered on. For example if Approve and Deny are supplied the data will only contain review results in which the decision maker approved or denied a review request.
  final pulumi.Input<List<dynamic>?>? decisions,

  /// The display name for the history definition.
  final pulumi.Input<String?>? displayName,

  /// The id of the access review history definition.
  final pulumi.Input<String?>? historyDefinitionId,

  /// Set of access review history instances for this history definition.
  final pulumi.Input<List<AccessReviewHistoryInstance>?>? instances,

  /// The interval for recurrence. For a quarterly review, the interval is 3 for type : absoluteMonthly.
  final pulumi.Input<int?>? interval,

  /// Access Review History Definition recurrence settings.
  final pulumi.Input<AccessReviewRecurrenceRange?>? range,

  /// The scope of the resource.
  required final pulumi.Input<String> scope,

  /// A collection of scopes used when selecting review history data
  final pulumi.Input<List<AccessReviewScope>?>? scopes,

  /// The recurrence type : weekly, monthly, etc.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'decisions': ?decisions,
      'displayName': ?displayName,
      'historyDefinitionId': ?historyDefinitionId,
      'instances':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessReviewHistoryInstance>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  AccessReviewHistoryInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'interval': ?interval,
      'range':
          ?pulumi.Input.mapOptionalInputValue<
            AccessReviewRecurrenceRange,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
      'scope': scope,
      'scopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessReviewScope>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  AccessReviewScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      decisions: pulumi.decodeOptionalInput(
        map['decisions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      historyDefinitionId: pulumi.decodeOptionalInput(
        map['historyDefinitionId'],
        pulumi.decodeString,
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, AccessReviewHistoryInstance.fromMap),
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      range: pulumi.decodeOptionalObjectInput(
        map['range'],
        AccessReviewRecurrenceRange.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeObjectList(value, AccessReviewScope.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
