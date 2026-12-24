// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CIDR block with an optional name.
class const CidrBlockResponseComposerV1beta1({
  /// CIDR block that must be specified in CIDR notation.
  required final pulumi.Input<String> cidrBlock,

  /// User-defined name that identifies the CIDR block.
  required final pulumi.Input<String> displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': cidrBlock,
      'displayName': displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeInput(map['cidrBlock'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
    );
  }
}
