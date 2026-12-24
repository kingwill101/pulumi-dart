// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_availability_zone_group_availability_zone_group_args_doc}
/// The set of arguments for AvailabilityZoneGroup.
/// {@endtemplate}
/// {@macro pulumi_ec2_availability_zone_group_availability_zone_group_args_doc}
class const AvailabilityZoneGroupArgs({
  /// Name of the Availability Zone Group.
  required final pulumi.Input<String> groupName,

  /// Indicates whether to enable or disable Availability Zone Group. Valid values: `opted-in` or `not-opted-in`.
  required final pulumi.Input<String> optInStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': groupName,
      'optInStatus': optInStatus,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      optInStatus: pulumi.decodeInput(map['optInStatus'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
