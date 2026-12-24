// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains the IpTag associated with the object.
class const IpTagResponse({
  /// The IP tag type. Example: FirstPartyUsage.
  final pulumi.Input<String?>? ipTagType,

  /// The value of the IP tag associated with the public IP. Example: SQL.
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipTagType': ?ipTagType, 'tag': ?tag};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipTagType: pulumi.decodeOptionalInput(
        map['ipTagType'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
