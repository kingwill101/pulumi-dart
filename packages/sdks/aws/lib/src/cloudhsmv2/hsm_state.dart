// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Hsm resources.
class const HsmState({
  /// The IDs of AZ in which HSM module will be located. Conflicts with `subnetId`.
  final pulumi.Input<String?>? availabilityZone,

  /// The ID of Cloud HSM v2 cluster to which HSM will be added.
  final pulumi.Input<String?>? clusterId,

  /// The ID of the ENI interface allocated for HSM module.
  final pulumi.Input<String?>? hsmEniId,

  /// The ID of the HSM module.
  final pulumi.Input<String?>? hsmId,

  /// The state of the HSM module.
  final pulumi.Input<String?>? hsmState,

  /// The IP address of HSM module. Must be within the CIDR of selected subnet.
  ///
  /// &gt; **NOTE:** Either `subnetId` or `availabilityZone` must be specified.
  final pulumi.Input<String?>? ipAddress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of subnet in which HSM module will be located. Conflicts with `availabilityZone`.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'clusterId': ?clusterId,
      'hsmEniId': ?hsmEniId,
      'hsmId': ?hsmId,
      'hsmState': ?hsmState,
      'ipAddress': ?ipAddress,
      'region': ?region,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      hsmEniId: pulumi.decodeOptionalInput(
        map['hsmEniId'],
        pulumi.decodeString,
      ),
      hsmId: pulumi.decodeOptionalInput(map['hsmId'], pulumi.decodeString),
      hsmState: pulumi.decodeOptionalInput(
        map['hsmState'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
