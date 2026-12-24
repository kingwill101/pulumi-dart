// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppHostingBuildSourceContainer({
  /// A URI representing a container for the backend to use.
  required final pulumi.Input<String> image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'image': image};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(image: pulumi.decodeInput(map['image'], pulumi.decodeString));
  }
}
