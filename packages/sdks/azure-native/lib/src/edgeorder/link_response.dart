// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Returns link related to the product.
class const LinkResponse({
  /// Type of link.
  required final pulumi.Input<String> linkType,

  /// Url of the link.
  required final pulumi.Input<String> linkUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'linkType': linkType, 'linkUrl': linkUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkType: pulumi.decodeInput(map['linkType'], pulumi.decodeString),
      linkUrl: pulumi.decodeInput(map['linkUrl'], pulumi.decodeString),
    );
  }
}
