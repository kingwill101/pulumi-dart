// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageOutputResourceContainer({
  /// Set of URIs for created containers.
  required final pulumi.Input<List<String>> imageUris,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageUris': imageUris, 'region': region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageUris: pulumi.decodeInput(
        map['imageUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
