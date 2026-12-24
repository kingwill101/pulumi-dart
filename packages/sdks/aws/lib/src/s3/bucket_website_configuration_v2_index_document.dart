// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketWebsiteConfigurationV2IndexDocument({
  /// Suffix that is appended to a request that is for a directory on the website endpoint. The suffix must not be empty and must not include a slash character. For example, if the suffix is `index.html` and you make a request to `samplebucket/images/`, the data that is returned will be for the object with the key name `images/index.html`.
  required final pulumi.Input<String> suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'suffix': suffix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(suffix: pulumi.decodeInput(map['suffix'], pulumi.decodeString));
  }
}
