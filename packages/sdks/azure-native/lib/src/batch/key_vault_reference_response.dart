// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies the Azure key vault associated with a Batch account.
class const KeyVaultReferenceResponse({
  /// The resource ID of the Azure key vault associated with the Batch account.
  required final pulumi.Input<String> id,

  /// The URL of the Azure key vault associated with the Batch account.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
