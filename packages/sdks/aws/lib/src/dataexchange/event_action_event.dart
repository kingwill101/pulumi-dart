// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_action_event_revision_published.dart';

class const EventActionEvent({
  /// Configuration for a Revision Published event.
  /// Described in `revisionPublished` Configuration Block below.
  required final pulumi.Input<EventActionEventRevisionPublished>
  revisionPublished,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'revisionPublished':
          pulumi.Input.mapInputValue<
            EventActionEventRevisionPublished,
            Map<String, dynamic>
          >(revisionPublished, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revisionPublished: pulumi.decodeObjectInput(
        map['revisionPublished'],
        EventActionEventRevisionPublished.fromMap,
      ),
    );
  }
}
