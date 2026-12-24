// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AliasPathMetadataResponse({
  /// The attributes of the token that the alias path is referring to.
  required final pulumi.Input<String> attributes,

  /// The type of the token that the alias path is referring to.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attributes': attributes, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(map['attributes'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
