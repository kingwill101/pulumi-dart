// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_finding_criteria.dart';

/// {@template pulumi_guardduty_filter_filter_args_doc}
/// The set of arguments for Filter.
/// {@endtemplate}
/// {@macro pulumi_guardduty_filter_filter_args_doc}
class const FilterArgs({
  /// Action that is to be applied to the findings that match the filter. Can be one of `ARCHIVE` or `NOOP`.
  required final pulumi.Input<String> action,

  /// Description of the filter.
  final pulumi.Input<String?>? description,

  /// ID of a GuardDuty detector, attached to your account.
  required final pulumi.Input<String> detectorId,

  /// Criteria to be used in the filter for querying findings. Contains one or more `criterion` blocks, documented below.
  required final pulumi.Input<FilterFindingCriteria> findingCriteria,

  /// Name of your filter.
  final pulumi.Input<String?>? name,

  /// Position of the filter in the list of current filters. Also specifies the order in which this filter is applied to the findings.
  required final pulumi.Input<int> rank,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags that you want to add to the Filter resource. A tag consists of a key and a value. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': ?description,
      'detectorId': detectorId,
      'findingCriteria':
          pulumi.Input.mapInputValue<
            FilterFindingCriteria,
            Map<String, dynamic>
          >(findingCriteria, (value) => value.toMap()),
      'name': ?name,
      'rank': rank,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      detectorId: pulumi.decodeInput(map['detectorId'], pulumi.decodeString),
      findingCriteria: pulumi.decodeObjectInput(
        map['findingCriteria'],
        FilterFindingCriteria.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeInput(map['rank'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
