// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketWebsite({
  /// Behaves as the bucket's directory index where missing objects are treated as potential directories.
  required final pulumi.Input<String> mainPageSuffix,

  /// The custom object to return when a requested resource is not found.
  required final pulumi.Input<String> notFoundPage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mainPageSuffix': mainPageSuffix,
      'notFoundPage': notFoundPage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mainPageSuffix: pulumi.decodeInput(
        map['mainPageSuffix'],
        pulumi.decodeString,
      ),
      notFoundPage: pulumi.decodeInput(
        map['notFoundPage'],
        pulumi.decodeString,
      ),
    );
  }
}
