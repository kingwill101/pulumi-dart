// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagFileGoogleDriveSourceResourceIds({
  /// The ID of the Google Drive file.
  required final pulumi.Input<String> resourceId,

  /// The type of the Google Drive resource. Only individual files are
  /// supported because each resource manages one RagFile.
  /// Default value is `RESOURCE_TYPE_FILE`.
  /// Possible values are: `RESOURCE_TYPE_FILE`.
  final pulumi.Input<String?>? resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceId': resourceId,
      'resourceType': ?resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
