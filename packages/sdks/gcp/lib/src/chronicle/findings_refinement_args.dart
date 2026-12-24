// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'findings_refinement_outcome_filter.dart';

/// {@template pulumi_chronicle_findings_refinement_findings_refinement_args_doc}
/// The set of arguments for FindingsRefinement.
/// {@endtemplate}
/// {@macro pulumi_chronicle_findings_refinement_findings_refinement_args_doc}
class const FindingsRefinementArgs({
  /// Display name of the findings refinement.
  final pulumi.Input<String?>? displayName,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The outcome filters for the findings refinement. These allow you to specify
  /// filters that are applied to the outcome variables in the detection.
  /// All filters must be true for a detection to match the findings refinement.
  /// Structure is documented below.
  final pulumi.Input<List<FindingsRefinementOutcomeFilter>?>? outcomeFilters,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The query for the findings refinement. Works in conjunction with the type
  /// field to determine the findings refinement behavior. The syntax of this
  /// query is the same as a UDM search string. See the following for more
  /// information:
  /// https://cloud.google.com/chronicle/docs/investigation/udm-search
  final pulumi.Input<String?>? query,

  /// DETECTION_EXCLUSION is the only supported type of findings refinement.
  /// Possible values:
  /// DETECTION_EXCLUSION
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'instance': instance,
      'location': location,
      'outcomeFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<FindingsRefinementOutcomeFilter>,
            List<Map<String, dynamic>>
          >(
            outcomeFilters,
            (value) =>
                pulumi.Input.encodeList<
                  FindingsRefinementOutcomeFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'query': ?query,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      outcomeFilters: pulumi.decodeOptionalInput(
        map['outcomeFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          FindingsRefinementOutcomeFilter.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
