// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_file_google_drive_source_resource_ids.dart';

class const AiRagFileGoogleDriveSource({
  /// The Google Drive file to import.
  /// Structure is documented below.
  required final pulumi.Input<AiRagFileGoogleDriveSourceResourceIds>
  resourceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceIds':
          pulumi.Input.mapInputValue<
            AiRagFileGoogleDriveSourceResourceIds,
            Map<String, dynamic>
          >(resourceIds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceIds: pulumi.decodeObjectInput(
        map['resourceIds'],
        AiRagFileGoogleDriveSourceResourceIds.fromMap,
      ),
    );
  }
}
