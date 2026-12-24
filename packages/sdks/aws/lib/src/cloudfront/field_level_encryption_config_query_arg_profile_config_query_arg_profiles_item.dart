// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FieldLevelEncryptionConfigQueryArgProfileConfigQueryArgProfilesItem({
  required final pulumi.Input<String> profileId,

  /// Query argument for field-level encryption query argument-profile mapping.
  required final pulumi.Input<String> queryArg,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'profileId': profileId, 'queryArg': queryArg};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
      queryArg: pulumi.decodeInput(map['queryArg'], pulumi.decodeString),
    );
  }
}
