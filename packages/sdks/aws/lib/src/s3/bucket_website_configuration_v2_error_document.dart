// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketWebsiteConfigurationV2ErrorDocument({
  /// Object key name to use when a 4XX class error occurs.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(key: pulumi.decodeInput(map['key'], pulumi.decodeString));
  }
}
