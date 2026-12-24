// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Edge action attachment information
class const EdgeActionAttachmentResponse({
  /// The attached resource Id
  required final pulumi.Input<String> attachedResourceId,

  /// The edge action attachment id
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedResourceId': attachedResourceId,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedResourceId: pulumi.decodeInput(
        map['attachedResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
