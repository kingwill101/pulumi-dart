// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleAppVersionDeploymentContainer({
  /// URI to the hosted container image in Google Container Registry. The URI must be fully qualified and include a tag or digest.
  /// Examples: "gcr.io/my-project/image:tag" or "gcr.io/my-project/image@digest"
  required final pulumi.Input<String> image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'image': image};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(image: pulumi.decodeInput(map['image'], pulumi.decodeString));
  }
}
