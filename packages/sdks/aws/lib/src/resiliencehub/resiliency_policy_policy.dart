// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resiliency_policy_policy_az.dart';
import 'resiliency_policy_policy_hardware.dart';
import 'resiliency_policy_policy_region.dart';
import 'resiliency_policy_policy_software.dart';

class const ResiliencyPolicyPolicy({
  /// Specifies Availability Zone failure policy. See `policy.az`
  final pulumi.Input<ResiliencyPolicyPolicyAz?>? az,

  /// Specifies Infrastructure failure policy. See `policy.hardware`
  final pulumi.Input<ResiliencyPolicyPolicyHardware?>? hardware,

  /// Specifies Region failure policy. `policy.region`
  final pulumi.Input<ResiliencyPolicyPolicyRegion?>? region,

  /// Specifies Application failure policy. See `policy.software`
  ///
  /// The following arguments are optional:
  final pulumi.Input<ResiliencyPolicyPolicySoftware?>? software,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'az':
          ?pulumi.Input.mapOptionalInputValue<
            ResiliencyPolicyPolicyAz,
            Map<String, dynamic>
          >(az, (value) => value.toMap()),
      'hardware':
          ?pulumi.Input.mapOptionalInputValue<
            ResiliencyPolicyPolicyHardware,
            Map<String, dynamic>
          >(hardware, (value) => value.toMap()),
      'region':
          ?pulumi.Input.mapOptionalInputValue<
            ResiliencyPolicyPolicyRegion,
            Map<String, dynamic>
          >(region, (value) => value.toMap()),
      'software':
          ?pulumi.Input.mapOptionalInputValue<
            ResiliencyPolicyPolicySoftware,
            Map<String, dynamic>
          >(software, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      az: pulumi.decodeOptionalObjectInput(
        map['az'],
        ResiliencyPolicyPolicyAz.fromMap,
      ),
      hardware: pulumi.decodeOptionalObjectInput(
        map['hardware'],
        ResiliencyPolicyPolicyHardware.fromMap,
      ),
      region: pulumi.decodeOptionalObjectInput(
        map['region'],
        ResiliencyPolicyPolicyRegion.fromMap,
      ),
      software: pulumi.decodeOptionalObjectInput(
        map['software'],
        ResiliencyPolicyPolicySoftware.fromMap,
      ),
    );
  }
}
