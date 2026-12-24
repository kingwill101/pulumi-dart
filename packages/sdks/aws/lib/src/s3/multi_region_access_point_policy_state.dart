// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multi_region_access_point_policy_details.dart';

/// Input properties used for looking up and filtering MultiRegionAccessPointPolicy resources.
class const MultiRegionAccessPointPolicyState({
  /// AWS account ID for the owner of the Multi-Region Access Point. Defaults to automatically determined account ID of the AWS provider.
  final pulumi.Input<String?>? accountId,

  /// Configuration block containing details about the policy for the Multi-Region Access Point. See `details` Block below for more details
  final pulumi.Input<MultiRegionAccessPointPolicyDetails?>? details,

  /// Last established policy for the Multi-Region Access Point.
  final pulumi.Input<String?>? established,

  /// Proposed policy for the Multi-Region Access Point.
  final pulumi.Input<String?>? proposed,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            MultiRegionAccessPointPolicyDetails,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'established': ?established,
      'proposed': ?proposed,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptionalObjectInput(
        map['details'],
        MultiRegionAccessPointPolicyDetails.fromMap,
      ),
      established: pulumi.decodeOptionalInput(
        map['established'],
        pulumi.decodeString,
      ),
      proposed: pulumi.decodeOptionalInput(
        map['proposed'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
