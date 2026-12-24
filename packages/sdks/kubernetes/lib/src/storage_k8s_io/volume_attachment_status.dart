// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_error.dart';

/// VolumeAttachmentStatus is the status of a VolumeAttachment request.
class const VolumeAttachmentStatus({
  /// attachError represents the last error encountered during attach operation, if any. This field must only be set by the entity completing the attach operation, i.e. the external-attacher.
  final pulumi.Input<VolumeError?>? attachError,

  /// attached indicates the volume is successfully attached. This field must only be set by the entity completing the attach operation, i.e. the external-attacher.
  required final pulumi.Input<bool> attached,

  /// attachmentMetadata is populated with any information returned by the attach operation, upon successful attach, that must be passed into subsequent WaitForAttach or Mount calls. This field must only be set by the entity completing the attach operation, i.e. the external-attacher.
  final pulumi.Input<Map<String, String>?>? attachmentMetadata,

  /// detachError represents the last error encountered during detach operation, if any. This field must only be set by the entity completing the detach operation, i.e. the external-attacher.
  final pulumi.Input<VolumeError?>? detachError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachError':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeError,
            Map<String, dynamic>
          >(attachError, (value) => value.toMap()),
      'attached': attached,
      'attachmentMetadata': ?attachmentMetadata,
      'detachError':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeError,
            Map<String, dynamic>
          >(detachError, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachError: pulumi.decodeOptionalObjectInput(
        map['attachError'],
        VolumeError.fromMap,
      ),
      attached: pulumi.decodeInput(map['attached'], pulumi.decodeBool),
      attachmentMetadata: pulumi.decodeOptionalInput(
        map['attachmentMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      detachError: pulumi.decodeOptionalObjectInput(
        map['detachError'],
        VolumeError.fromMap,
      ),
    );
  }
}
