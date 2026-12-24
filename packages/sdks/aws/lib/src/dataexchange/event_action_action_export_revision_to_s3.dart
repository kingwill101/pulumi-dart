// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_action_action_export_revision_to_s3_encryption.dart';
import 'event_action_action_export_revision_to_s3_revision_destination.dart';

class const EventActionActionExportRevisionToS3({
  /// Configures server-side encryption of the exported revision.
  /// Described in `encryption` Configuration Block below.
  final pulumi.Input<EventActionActionExportRevisionToS3Encryption?>?
  encryption,

  /// Configures the S3 destination of the exported revision.
  /// Described in `revisionDestination` Configuration Block below.
  required final pulumi.Input<
    EventActionActionExportRevisionToS3RevisionDestination
  >
  revisionDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EventActionActionExportRevisionToS3Encryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'revisionDestination':
          pulumi.Input.mapInputValue<
            EventActionActionExportRevisionToS3RevisionDestination,
            Map<String, dynamic>
          >(revisionDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EventActionActionExportRevisionToS3Encryption.fromMap,
      ),
      revisionDestination: pulumi.decodeObjectInput(
        map['revisionDestination'],
        EventActionActionExportRevisionToS3RevisionDestination.fromMap,
      ),
    );
  }
}
