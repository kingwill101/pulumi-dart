// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMultiRegionAccessPointsAccessPointPublicAccessBlock({
  /// Whether Amazon S3 should block public ACLs for buckets in this account.
  required final pulumi.Input<bool> blockPublicAcls,

  /// Whether Amazon S3 should block public bucket policies for buckets in this account.
  required final pulumi.Input<bool> blockPublicPolicy,

  /// Whether Amazon S3 should ignore public ACLs for buckets in this account.
  required final pulumi.Input<bool> ignorePublicAcls,

  /// Whether Amazon S3 should restrict public bucket policies for buckets in this account.
  required final pulumi.Input<bool> restrictPublicBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockPublicAcls': blockPublicAcls,
      'blockPublicPolicy': blockPublicPolicy,
      'ignorePublicAcls': ignorePublicAcls,
      'restrictPublicBuckets': restrictPublicBuckets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockPublicAcls: pulumi.decodeInput(
        map['blockPublicAcls'],
        pulumi.decodeBool,
      ),
      blockPublicPolicy: pulumi.decodeInput(
        map['blockPublicPolicy'],
        pulumi.decodeBool,
      ),
      ignorePublicAcls: pulumi.decodeInput(
        map['ignorePublicAcls'],
        pulumi.decodeBool,
      ),
      restrictPublicBuckets: pulumi.decodeInput(
        map['restrictPublicBuckets'],
        pulumi.decodeBool,
      ),
    );
  }
}
