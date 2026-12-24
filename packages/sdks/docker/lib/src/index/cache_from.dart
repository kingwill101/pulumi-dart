// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains a list of images to reference when building using a cache
class const CacheFrom({
  /// Specifies cached images
  final pulumi.Input<List<String>?>? images,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'images': ?images};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      images: pulumi.decodeOptionalInput(
        map['images'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
