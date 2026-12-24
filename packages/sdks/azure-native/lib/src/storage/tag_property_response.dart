// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A tag of the LegalHold of a blob container.
class const TagPropertyResponse({
  /// Returns the Object ID of the user who added the tag.
  required final pulumi.Input<String> objectIdentifier,

  /// The tag value.
  required final pulumi.Input<String> tag,

  /// Returns the Tenant ID that issued the token for the user who added the tag.
  required final pulumi.Input<String> tenantId,

  /// Returns the date and time the tag was added.
  required final pulumi.Input<String> timestamp,

  /// Returns the User Principal Name of the user who added the tag.
  required final pulumi.Input<String> upn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectIdentifier': objectIdentifier,
      'tag': tag,
      'tenantId': tenantId,
      'timestamp': timestamp,
      'upn': upn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectIdentifier: pulumi.decodeInput(
        map['objectIdentifier'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
      upn: pulumi.decodeInput(map['upn'], pulumi.decodeString),
    );
  }
}
