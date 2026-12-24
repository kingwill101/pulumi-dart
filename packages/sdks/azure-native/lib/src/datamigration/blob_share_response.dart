// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Blob container storage information.
class const BlobShareResponse({
  /// SAS URI of Azure Storage Account Container.
  final pulumi.Input<String?>? sasUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sasUri': ?sasUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasUri: pulumi.decodeOptionalInput(map['sasUri'], pulumi.decodeString),
    );
  }
}
