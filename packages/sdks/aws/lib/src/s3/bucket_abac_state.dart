// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_abac_abac_status.dart';

/// Input properties used for looking up and filtering BucketAbac resources.
class const BucketAbacState({
  /// ABAC status configuration. See `abacStatus` Block for details.
  final pulumi.Input<BucketAbacAbacStatus?>? abacStatus,

  /// General purpose bucket that you want to create the metadata configuration for.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abacStatus':
          ?pulumi.Input.mapOptionalInputValue<
            BucketAbacAbacStatus,
            Map<String, dynamic>
          >(abacStatus, (value) => value.toMap()),
      'bucket': ?bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abacStatus: pulumi.decodeOptionalObjectInput(
        map['abacStatus'],
        BucketAbacAbacStatus.fromMap,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
