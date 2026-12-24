// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_code_enum_value_response.dart';

/// Definition of InstanceStatusEvent
class const InstanceStatusEventResponse({
  /// &lt;p&gt;The event code.&lt;/p&gt;
  final pulumi.Input<EventCodeEnumValueResponse?>? code,

  /// &lt;p&gt;A description of the event.&lt;/p&gt; &lt;p&gt;After a scheduled event is completed, it can still be described for up to a week. If the event has been completed, this description starts with the following text: [Completed].&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;The ID of the event.&lt;/p&gt;
  final pulumi.Input<String?>? instanceEventId,

  /// &lt;p&gt;The latest scheduled end time for the event.&lt;/p&gt;
  final pulumi.Input<String?>? notAfter,

  /// &lt;p&gt;The earliest scheduled start time for the event.&lt;/p&gt;
  final pulumi.Input<String?>? notBefore,

  /// &lt;p&gt;The deadline for starting the event.&lt;/p&gt;
  final pulumi.Input<String?>? notBeforeDeadline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code':
          ?pulumi.Input.mapOptionalInputValue<
            EventCodeEnumValueResponse,
            Map<String, dynamic>
          >(code, (value) => value.toMap()),
      'description': ?description,
      'instanceEventId': ?instanceEventId,
      'notAfter': ?notAfter,
      'notBefore': ?notBefore,
      'notBeforeDeadline': ?notBeforeDeadline,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalObjectInput(
        map['code'],
        EventCodeEnumValueResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceEventId: pulumi.decodeOptionalInput(
        map['instanceEventId'],
        pulumi.decodeString,
      ),
      notAfter: pulumi.decodeOptionalInput(
        map['notAfter'],
        pulumi.decodeString,
      ),
      notBefore: pulumi.decodeOptionalInput(
        map['notBefore'],
        pulumi.decodeString,
      ),
      notBeforeDeadline: pulumi.decodeOptionalInput(
        map['notBeforeDeadline'],
        pulumi.decodeString,
      ),
    );
  }
}
