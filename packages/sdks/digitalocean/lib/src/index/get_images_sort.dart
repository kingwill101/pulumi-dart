// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagesSort({
  /// The sort direction. This may be either `asc` or `desc`.
  final pulumi.Input<String?>? direction,

  /// Sort the images by this key. This may be one of `distribution`, `errorMessage`, `id`,
  /// `image`, `minDiskSize`, `name`, `private`, `sizeGigabytes`, `slug`, `status`, or `type`.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': ?direction, 'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
