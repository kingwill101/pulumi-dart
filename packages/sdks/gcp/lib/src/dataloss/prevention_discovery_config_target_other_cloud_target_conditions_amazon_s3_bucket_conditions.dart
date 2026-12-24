// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetOtherCloudTargetConditionsAmazonS3BucketConditions({
  /// Bucket types that should be profiled. Optional. Defaults to TYPE_ALL_SUPPORTED if unspecified. Possible values: ["TYPE_ALL_SUPPORTED", "TYPE_GENERAL_PURPOSE"]
  final pulumi.Input<List<String>?>? bucketTypes,

  /// Object classes that should be profiled. Optional. Defaults to ALL_SUPPORTED_CLASSES if unspecified. Possible values: ["ALL_SUPPORTED_CLASSES", "STANDARD", "STANDARD_INFREQUENT_ACCESS", "GLACIER_INSTANT_RETRIEVAL", "INTELLIGENT_TIERING"]
  final pulumi.Input<List<String>?>? objectStorageClasses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketTypes': ?bucketTypes,
      'objectStorageClasses': ?objectStorageClasses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketTypes: pulumi.decodeOptionalInput(
        map['bucketTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectStorageClasses: pulumi.decodeOptionalInput(
        map['objectStorageClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
