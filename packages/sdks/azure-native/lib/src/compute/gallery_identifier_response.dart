// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the gallery unique name.
class const GalleryIdentifierResponse({
  /// The unique name of the Shared Image Gallery. This name is generated automatically by Azure.
  required final pulumi.Input<String> uniqueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uniqueName': uniqueName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uniqueName: pulumi.decodeInput(map['uniqueName'], pulumi.decodeString),
    );
  }
}
