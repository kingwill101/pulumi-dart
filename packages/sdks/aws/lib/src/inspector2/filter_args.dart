// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_filter_criteria.dart';

/// {@template pulumi_inspector2_filter_filter_args_doc}
/// The set of arguments for Filter.
/// {@endtemplate}
/// {@macro pulumi_inspector2_filter_filter_args_doc}
class const FilterArgs({
  /// Action to be applied to the findings that maatch the filter. Possible values are `NONE` and `SUPPRESS`
  required final pulumi.Input<String> action,

  /// Description
  final pulumi.Input<String?>? description,

  /// Details on the filter criteria. Documented below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<FilterFilterCriteria>> filterCriterias,

  /// Name of the filter.
  final pulumi.Input<String?>? name,

  /// Reason for creating the filter
  final pulumi.Input<String?>? reason,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': ?description,
      'filterCriterias':
          pulumi.Input.mapInputValue<
            List<FilterFilterCriteria>,
            List<Map<String, dynamic>>
          >(
            filterCriterias,
            (value) =>
                pulumi.Input.encodeList<
                  FilterFilterCriteria,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'reason': ?reason,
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
      filterCriterias: pulumi.decodeInput(
        map['filterCriterias'],
        (value) => pulumi.decodeObjectList(value, FilterFilterCriteria.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
