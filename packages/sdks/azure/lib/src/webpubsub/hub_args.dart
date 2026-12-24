// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_event_handler.dart';
import 'hub_event_listener.dart';

/// {@template pulumi_webpubsub_hub_hub_args_doc}
/// The set of arguments for Hub.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_hub_hub_args_doc}
class const HubArgs({
  /// Is anonymous connections are allowed for this hub? Defaults to `false`.
  /// Possible values are `true`, `false`.
  final pulumi.Input<bool?>? anonymousConnectionsEnabled,

  /// An `eventHandler` block as defined below.
  ///
  /// &gt; **Note:** User can change the order of `eventHandler` to change the priority accordingly.
  final pulumi.Input<List<HubEventHandler>?>? eventHandlers,

  /// An `eventListener` block as defined below.
  ///
  /// &gt; **Note:** The managed identity of Web PubSub service must be enabled and the identity must have the "Azure Event Hubs Data sender" role to access the Event Hub.
  final pulumi.Input<List<HubEventListener>?>? eventListeners,

  /// The name of the Web Pubsub hub service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the id of the Web Pubsub. Changing this forces a new resource to be created.
  required final pulumi.Input<String> webPubsubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anonymousConnectionsEnabled': ?anonymousConnectionsEnabled,
      'eventHandlers':
          ?pulumi.Input.mapOptionalInputValue<
            List<HubEventHandler>,
            List<Map<String, dynamic>>
          >(
            eventHandlers,
            (value) =>
                pulumi.Input.encodeList<HubEventHandler, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'eventListeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<HubEventListener>,
            List<Map<String, dynamic>>
          >(
            eventListeners,
            (value) =>
                pulumi.Input.encodeList<HubEventListener, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
      'webPubsubId': webPubsubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anonymousConnectionsEnabled: pulumi.decodeOptionalInput(
        map['anonymousConnectionsEnabled'],
        pulumi.decodeBool,
      ),
      eventHandlers: pulumi.decodeOptionalInput(
        map['eventHandlers'],
        (value) => pulumi.decodeObjectList(value, HubEventHandler.fromMap),
      ),
      eventListeners: pulumi.decodeOptionalInput(
        map['eventListeners'],
        (value) => pulumi.decodeObjectList(value, HubEventListener.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      webPubsubId: pulumi.decodeInput(map['webPubsubId'], pulumi.decodeString),
    );
  }
}
