// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AccessControlTranslation
class const AccessControlTranslationResponse({
  /// Specifies the replica ownership. For default and valid values, see [PUT bucket replication](https://docs.aws.amazon.com/AmazonS3/latest/API/RESTBucketPUTreplication.html) in the *Amazon S3 API Reference*.
  final pulumi.Input<String?>? owner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'owner': ?owner};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
    );
  }
}
