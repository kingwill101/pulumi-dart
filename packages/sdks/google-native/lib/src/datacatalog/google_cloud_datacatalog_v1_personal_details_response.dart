// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Entry metadata relevant only to the user and private to them.
class const GoogleCloudDatacatalogV1PersonalDetailsResponse({
  /// Set if the entry is starred; unset otherwise.
  required final pulumi.Input<String> starTime,

  /// True if the entry is starred by the user; false otherwise.
  required final pulumi.Input<bool> starred,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'starTime': starTime, 'starred': starred};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      starTime: pulumi.decodeInput(map['starTime'], pulumi.decodeString),
      starred: pulumi.decodeInput(map['starred'], pulumi.decodeBool),
    );
  }
}
