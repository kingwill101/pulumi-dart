// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstancePscAttachmentDetail({
  /// Service attachment URI which your self-created PscConnection should use as target.
  required final pulumi.Input<String> connectionType,

  /// Service attachment URI which your self-created PscConnection should use as target.
  required final pulumi.Input<String> serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionType': connectionType,
      'serviceAttachment': serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionType: pulumi.decodeInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
