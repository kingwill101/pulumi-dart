// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resources_tag_filter.dart';

/// {@template pulumi_resourcegroupstaggingapi_get_resources_get_resources_args_doc}
/// Arguments for getResources.
/// {@endtemplate}
/// {@macro pulumi_resourcegroupstaggingapi_get_resources_get_resources_args_doc}
class const GetResourcesArgs({
  /// Specifies whether to exclude resources that are compliant with the tag policy. You can use this parameter only if the `includeComplianceDetails` argument is also set to `true`.
  final pulumi.Input<bool?>? excludeCompliantResources,

  /// Specifies whether to include details regarding the compliance with the effective tag policy.
  final pulumi.Input<bool?>? includeComplianceDetails,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies a list of ARNs of resources for which you want to retrieve tag data. Conflicts with `filter`.
  final pulumi.Input<List<String>?>? resourceArnLists,

  /// Constraints on the resources that you want returned. The format of each resource type is `service:resourceType`. For example, specifying a resource type of `ec2` returns all Amazon EC2 resources (which includes EC2 instances). Specifying a resource type of `ec2:instance` returns only EC2 instances.
  final pulumi.Input<List<String>?>? resourceTypeFilters,

  /// Specifies a list of Tag Filters (keys and values) to restrict the output to only those resources that have the specified tag and, if included, the specified value. See Tag Filter below. Conflicts with `resourceArnList`.
  final pulumi.Input<List<GetResourcesTagFilter>?>? tagFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeCompliantResources': ?excludeCompliantResources,
      'includeComplianceDetails': ?includeComplianceDetails,
      'region': ?region,
      'resourceArnLists': ?resourceArnLists,
      'resourceTypeFilters': ?resourceTypeFilters,
      'tagFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetResourcesTagFilter>,
            List<Map<String, dynamic>>
          >(
            tagFilters,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcesTagFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeCompliantResources: pulumi.decodeOptionalInput(
        map['excludeCompliantResources'],
        pulumi.decodeBool,
      ),
      includeComplianceDetails: pulumi.decodeOptionalInput(
        map['includeComplianceDetails'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArnLists: pulumi.decodeOptionalInput(
        map['resourceArnLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceTypeFilters: pulumi.decodeOptionalInput(
        map['resourceTypeFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagFilters: pulumi.decodeOptionalInput(
        map['tagFilters'],
        (value) =>
            pulumi.decodeObjectList(value, GetResourcesTagFilter.fromMap),
      ),
    );
  }
}
