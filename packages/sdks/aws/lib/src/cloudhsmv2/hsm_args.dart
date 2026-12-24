// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudhsmv2_hsm_hsm_args_doc}
/// The set of arguments for Hsm.
/// {@endtemplate}
/// {@macro pulumi_cloudhsmv2_hsm_hsm_args_doc}
class const HsmArgs({
  /// The IDs of AZ in which HSM module will be located. Conflicts with `subnetId`.
  final pulumi.Input<String?>? availabilityZone,

  /// The ID of Cloud HSM v2 cluster to which HSM will be added.
  required final pulumi.Input<String> clusterId,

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
      'clusterId': clusterId,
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
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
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
