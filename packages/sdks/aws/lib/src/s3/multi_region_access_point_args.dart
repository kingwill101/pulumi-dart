// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multi_region_access_point_details.dart';

/// {@template pulumi_s3_control_multi_region_access_point_multi_region_access_point_args_doc}
/// The set of arguments for MultiRegionAccessPoint.
/// {@endtemplate}
/// {@macro pulumi_s3_control_multi_region_access_point_multi_region_access_point_args_doc}
class const MultiRegionAccessPointArgs({
  /// AWS account ID for the owner of the buckets for which you want to create a Multi-Region Access Point. Defaults to automatically determined account ID of the AWS provider.
  final pulumi.Input<String?>? accountId,

  /// Configuration block containing details about the Multi-Region Access Point. See `details` Block below.
  required final pulumi.Input<MultiRegionAccessPointDetails> details,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'details':
          pulumi.Input.mapInputValue<
            MultiRegionAccessPointDetails,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeObjectInput(
        map['details'],
        MultiRegionAccessPointDetails.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
