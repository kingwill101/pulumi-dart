// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_abac_abac_status.dart';

/// {@template pulumi_s3_bucket_abac_bucket_abac_args_doc}
/// The set of arguments for BucketAbac.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_abac_bucket_abac_args_doc}
class const BucketAbacArgs({
  /// ABAC status configuration. See `abacStatus` Block for details.
  required final pulumi.Input<BucketAbacAbacStatus> abacStatus,

  /// General purpose bucket that you want to create the metadata configuration for.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abacStatus':
          pulumi.Input.mapInputValue<
            BucketAbacAbacStatus,
            Map<String, dynamic>
          >(abacStatus, (value) => value.toMap()),
      'bucket': bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abacStatus: pulumi.decodeObjectInput(
        map['abacStatus'],
        BucketAbacAbacStatus.fromMap,
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
