// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigNodeImageConfig({
  /// The Operating System image for the node pool. This is a private feature, please contact your Google account team for allowlisting this feature.
  required final pulumi.Input<String> image,

  /// The GCP project storing the Operating System image for the node pool. This is a private feature, please contact your Google account team for allowlisting this feature.
  required final pulumi.Input<String> imageProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'image': image, 'imageProject': imageProject};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      imageProject: pulumi.decodeInput(
        map['imageProject'],
        pulumi.decodeString,
      ),
    );
  }
}
