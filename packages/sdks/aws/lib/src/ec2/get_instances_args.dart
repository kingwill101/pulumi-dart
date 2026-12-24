// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instances_filter.dart';

/// {@template pulumi_ec2_get_instances_get_instances_args_doc}
/// Arguments for getInstances.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_instances_get_instances_args_doc}
class const GetInstancesArgs({
  /// One or more filters to apply to the search.
  /// If multiple `filter` blocks are provided, they all must be true.
  /// For a full reference of filter names, see [describe-instances in the AWS CLI reference](http://docs.aws.amazon.com/cli/latest/reference/ec2/describe-instances.html).
  /// See `filter` Block below.
  final pulumi.Input<List<GetInstancesFilter>?>? filters,

  /// List of instance states that should be applicable to the desired instances. The permitted values are: `pending, running, shutting-down, stopped, stopping, terminated`. The default value is `running`.
  final pulumi.Input<List<String>?>? instanceStateNames,

  /// Map of tags, each pair of which must
  /// exactly match a pair on desired instances.
  final pulumi.Input<Map<String, String>?>? instanceTags,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetInstancesFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstancesFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceStateNames': ?instanceStateNames,
      'instanceTags': ?instanceTags,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetInstancesFilter.fromMap),
      ),
      instanceStateNames: pulumi.decodeOptionalInput(
        map['instanceStateNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceTags: pulumi.decodeOptionalInput(
        map['instanceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
