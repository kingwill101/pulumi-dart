// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_finding_criteria.dart';

/// Input properties used for looking up and filtering Filter resources.
class const FilterState({
  /// Action that is to be applied to the findings that match the filter. Can be one of `ARCHIVE` or `NOOP`.
  final pulumi.Input<String?>? action,

  /// ARN of the GuardDuty filter.
  final pulumi.Input<String?>? arn,

  /// Description of the filter.
  final pulumi.Input<String?>? description,

  /// ID of a GuardDuty detector, attached to your account.
  final pulumi.Input<String?>? detectorId,

  /// Criteria to be used in the filter for querying findings. Contains one or more `criterion` blocks, documented below.
  final pulumi.Input<FilterFindingCriteria?>? findingCriteria,

  /// Name of your filter.
  final pulumi.Input<String?>? name,

  /// Position of the filter in the list of current filters. Also specifies the order in which this filter is applied to the findings.
  final pulumi.Input<int?>? rank,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags that you want to add to the Filter resource. A tag consists of a key and a value. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'arn': ?arn,
      'description': ?description,
      'detectorId': ?detectorId,
      'findingCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            FilterFindingCriteria,
            Map<String, dynamic>
          >(findingCriteria, (value) => value.toMap()),
      'name': ?name,
      'rank': ?rank,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      detectorId: pulumi.decodeOptionalInput(
        map['detectorId'],
        pulumi.decodeString,
      ),
      findingCriteria: pulumi.decodeOptionalObjectInput(
        map['findingCriteria'],
        FilterFindingCriteria.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeOptionalInput(map['rank'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
