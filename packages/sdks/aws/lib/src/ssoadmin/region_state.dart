// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_timeouts.dart';

/// Input properties used for looking up and filtering Region resources.
class const RegionState({
  /// ARN of the IAM Identity Center instance.
  final pulumi.Input<String?>? instanceArn,

  /// Region where Terraform calls the SSO Admin API for this resource. Defaults to the Region in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS Region to add (for example, `us-east-1`). Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? regionName,

  /// Current Region status. Valid values are `ACTIVE`, `ADDING`, and `REMOVING`.
  final pulumi.Input<String?>? status,
  final pulumi.Input<RegionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceArn': ?instanceArn,
      'region': ?region,
      'regionName': ?regionName,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RegionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceArn: pulumi.decodeOptionalInput(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionName: pulumi.decodeOptionalInput(
        map['regionName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RegionTimeouts.fromMap,
      ),
    );
  }
}
