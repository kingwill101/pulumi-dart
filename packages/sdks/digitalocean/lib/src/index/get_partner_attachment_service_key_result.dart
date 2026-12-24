// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPartnerAttachmentServiceKey.
class const GetPartnerAttachmentServiceKeyResult({
  final String? attachmentId,
  final String? createdAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? state,
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': ?attachmentId,
      'createdAt': ?createdAt,
      'id': ?id,
      'state': ?state,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeOptional(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
