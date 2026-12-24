// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationImageConfiguration({
  /// The image URI.
  required final pulumi.Input<String> imageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageUri': imageUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
    );
  }
}
