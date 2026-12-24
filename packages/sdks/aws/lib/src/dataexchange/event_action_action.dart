// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_action_action_export_revision_to_s3.dart';

class const EventActionAction({
  /// Configuration for an Export Revision to S3 action.
  /// Described in `exportRevisionToS3` Configuration Block
  required final pulumi.Input<EventActionActionExportRevisionToS3>
  exportRevisionToS3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportRevisionToS3':
          pulumi.Input.mapInputValue<
            EventActionActionExportRevisionToS3,
            Map<String, dynamic>
          >(exportRevisionToS3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportRevisionToS3: pulumi.decodeObjectInput(
        map['exportRevisionToS3'],
        EventActionActionExportRevisionToS3.fromMap,
      ),
    );
  }
}
