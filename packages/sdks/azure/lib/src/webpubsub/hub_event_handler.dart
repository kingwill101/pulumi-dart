// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_event_handler_auth.dart';

class const HubEventHandler({
  /// An `auth` block as defined below.
  final pulumi.Input<HubEventHandlerAuth?>? auth,

  /// Specifies the list of system events. Supported values are `connect`, `connected` and `disconnected`.
  final pulumi.Input<List<String>?>? systemEvents,

  /// The Event Handler URL Template. Two predefined parameters `{hub}` and `{event}` are available to use in the template. The value of the EventHandler URL is dynamically calculated when the client request comes in. Example: `http://example.com/api/{hub}/{event}`.
  required final pulumi.Input<String> urlTemplate,

  /// Specifies the matching event names. There are 3 kind of patterns supported: * `*` matches any event name * `,` Combine multiple events with `,` for example `event1,event2`, it matches event `event1` and `event2` * The single event name, for example `event1`, it matches `event1`.
  final pulumi.Input<String?>? userEventPattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            HubEventHandlerAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'systemEvents': ?systemEvents,
      'urlTemplate': urlTemplate,
      'userEventPattern': ?userEventPattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalObjectInput(
        map['auth'],
        HubEventHandlerAuth.fromMap,
      ),
      systemEvents: pulumi.decodeOptionalInput(
        map['systemEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      urlTemplate: pulumi.decodeInput(map['urlTemplate'], pulumi.decodeString),
      userEventPattern: pulumi.decodeOptionalInput(
        map['userEventPattern'],
        pulumi.decodeString,
      ),
    );
  }
}
