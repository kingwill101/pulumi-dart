// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorsTag properties.
class const AkriConnectorsTagResponse({
  /// The tag of the image.
  required final pulumi.Input<String> tag,

  /// AkriConnectorsTagDigestType values.
  /// Expected value is 'Tag'.
  required final pulumi.Input<String> tagDigestType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tag': tag, 'tagDigestType': tagDigestType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      tagDigestType: pulumi.decodeInput(
        map['tagDigestType'],
        pulumi.decodeString,
      ),
    );
  }
}
