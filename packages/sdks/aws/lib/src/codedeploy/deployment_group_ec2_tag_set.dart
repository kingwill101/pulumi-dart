// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_group_ec2_tag_set_ec2_tag_filter.dart';

class const DeploymentGroupEc2TagSet({
  /// Tag filters associated with the deployment group. See the AWS docs for details.
  final pulumi.Input<List<DeploymentGroupEc2TagSetEc2TagFilter>?>?
  ec2TagFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ec2TagFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentGroupEc2TagSetEc2TagFilter>,
            List<Map<String, dynamic>>
          >(
            ec2TagFilters,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentGroupEc2TagSetEc2TagFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ec2TagFilters: pulumi.decodeOptionalInput(
        map['ec2TagFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentGroupEc2TagSetEc2TagFilter.fromMap,
        ),
      ),
    );
  }
}
