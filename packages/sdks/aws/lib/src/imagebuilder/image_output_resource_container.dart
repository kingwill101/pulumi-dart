// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageOutputResourceContainer({
  /// Set of URIs for created containers.
  final pulumi.Input<List<String>?>? imageUris,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageUris': ?imageUris, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageUris: pulumi.decodeOptionalInput(
        map['imageUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
