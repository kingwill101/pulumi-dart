// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'actor_response.dart';
import 'request_response.dart';
import 'source_response.dart';
import 'target_response.dart';

/// The content of the event request message.
class const EventContentResponse({
  /// The action that encompasses the provided event.
  final pulumi.Input<String?>? action,

  /// The agent that initiated the event. For most situations, this could be from the authorization context of the request.
  final pulumi.Input<ActorResponse?>? actor,

  /// The event ID.
  final pulumi.Input<String?>? id,

  /// The request that generated the event.
  final pulumi.Input<RequestResponse?>? request,

  /// The registry node that generated the event. Put differently, while the actor initiates the event, the source generates it.
  final pulumi.Input<SourceResponse?>? source,

  /// The target of the event.
  final pulumi.Input<TargetResponse?>? target,

  /// The time at which the event occurred.
  final pulumi.Input<String?>? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'actor':
          ?pulumi.Input.mapOptionalInputValue<
            ActorResponse,
            Map<String, dynamic>
          >(actor, (value) => value.toMap()),
      'id': ?id,
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            RequestResponse,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            SourceResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            TargetResponse,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'timestamp': ?timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      actor: pulumi.decodeOptionalObjectInput(
        map['actor'],
        ActorResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        RequestResponse.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        SourceResponse.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        TargetResponse.fromMap,
      ),
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
