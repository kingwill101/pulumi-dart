// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_timeouts.dart';

/// {@template pulumi_ssoadmin_region_region_args_doc}
/// The set of arguments for Region.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_region_region_args_doc}
class const RegionArgs({
  /// ARN of the IAM Identity Center instance.
  required final pulumi.Input<String> instanceArn,

  /// Region where Terraform calls the SSO Admin API for this resource. Defaults to the Region in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS Region to add (for example, `us-east-1`). Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> regionName,
  final pulumi.Input<RegionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceArn': instanceArn,
      'region': ?region,
      'regionName': regionName,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RegionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionName: pulumi.decodeInput(map['regionName'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RegionTimeouts.fromMap,
      ),
    );
  }
}
