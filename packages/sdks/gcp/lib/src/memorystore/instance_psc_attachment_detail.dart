// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePscAttachmentDetail({
  /// (Output)
  /// Output Only. Type of a PSC Connection.
  /// Possible values:
  /// CONNECTION_TYPE_DISCOVERY
  /// CONNECTION_TYPE_PRIMARY
  /// CONNECTION_TYPE_READER
  final pulumi.Input<String?>? connectionType,

  /// (Output)
  /// Output only. The service attachment which is the target of the PSC connection, in the form of projects/{project-id}/regions/{region}/serviceAttachments/{service-attachment-id}.
  final pulumi.Input<String?>? serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionType': ?connectionType,
      'serviceAttachment': ?serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeOptionalInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
