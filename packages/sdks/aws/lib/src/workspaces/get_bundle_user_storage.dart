// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBundleUserStorage({
  /// Size of the user storage.
  required final pulumi.Input<String> capacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': capacity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeString),
    );
  }
}
