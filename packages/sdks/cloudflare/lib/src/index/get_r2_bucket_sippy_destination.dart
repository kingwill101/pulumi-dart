// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetR2BucketSippyDestination({
  /// ID of the Cloudflare API token used when writing objects to this
  /// bucket.
  required final pulumi.Input<String> accessKeyId,
  required final pulumi.Input<String> account,

  /// Name of the bucket on the provider.
  required final pulumi.Input<String> bucket,

  /// Available values: "r2".
  required final pulumi.Input<String> r2BucketSippyProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': accessKeyId,
      'account': account,
      'bucket': bucket,
      'r2BucketSippyProvider': r2BucketSippyProvider,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeInput(map['accessKeyId'], pulumi.decodeString),
      account: pulumi.decodeInput(map['account'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      r2BucketSippyProvider: pulumi.decodeInput(
        map['r2BucketSippyProvider'],
        pulumi.decodeString,
      ),
    );
  }
}
