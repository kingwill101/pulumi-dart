// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP tag associated with the public IP address.
class const IpTagResponse({
  /// IP tag type. Example: FirstPartyUsage.
  required final pulumi.Input<String> ipTagType,

  /// IP tag associated with the public IP. Example: SQL, Storage etc.
  required final pulumi.Input<String> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipTagType': ipTagType, 'tag': tag};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipTagType: pulumi.decodeInput(map['ipTagType'], pulumi.decodeString),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
    );
  }
}
