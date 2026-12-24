// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_filter.dart';

/// {@template pulumi_workloadmanager_v1_evaluation_args_doc}
/// The set of arguments for Evaluation.
/// {@endtemplate}
/// {@macro pulumi_workloadmanager_v1_evaluation_args_doc}
class const EvaluationArgs({
  /// The Cloud Storage bucket name for custom rules.
  final pulumi.Input<String?>? customRulesBucket,

  /// Description of the Evaluation
  final pulumi.Input<String?>? description,

  /// Required. Id of the requesting object
  required final pulumi.Input<String> evaluationId,

  /// Labels as key value pairs
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// name of resource names have the form 'projects/{project_id}/locations/{location_id}/evaluations/{evaluation_id}'
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// annotations as key value pairs
  final pulumi.Input<ResourceFilter?>? resourceFilter,

  /// the name of the rule
  final pulumi.Input<List<String>?>? ruleNames,

  /// crontab format schedule for scheduled evaluation, currently only support the following schedule: "0 */1 * * *", "0 */6 * * *", "0 */12 * * *", "0 0 */1 * *", "0 0 */7 * *",
  final pulumi.Input<String?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRulesBucket': ?customRulesBucket,
      'description': ?description,
      'evaluationId': evaluationId,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'requestId': ?requestId,
      'resourceFilter':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceFilter,
            Map<String, dynamic>
          >(resourceFilter, (value) => value.toMap()),
      'ruleNames': ?ruleNames,
      'schedule': ?schedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRulesBucket: pulumi.decodeOptionalInput(
        map['customRulesBucket'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      evaluationId: pulumi.decodeInput(
        map['evaluationId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      resourceFilter: pulumi.decodeOptionalObjectInput(
        map['resourceFilter'],
        ResourceFilter.fromMap,
      ),
      ruleNames: pulumi.decodeOptionalInput(
        map['ruleNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
    );
  }
}
