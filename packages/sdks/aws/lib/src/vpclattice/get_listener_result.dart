// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_default_action.dart';

/// Result data returned by getListener.
class const GetListenerResult({
  /// ARN of the listener.
  final String? arn,

  /// Date and time that the listener was created.
  final String? createdAt,

  /// Action for the default listener rule. See `defaultAction` Block below.
  final List<GetListenerDefaultAction>? defaultActions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date and time the listener was last updated.
  final String? lastUpdatedAt,

  /// ID of the listener.
  final String? listenerId,
  final String? listenerIdentifier,

  /// Name of the listener.
  final String? name,

  /// Listener port.
  final int? port,

  /// Listener protocol. Either `HTTPS` or `HTTP`.
  final String? protocol,
  final String? region,

  /// ARN of the service.
  final String? serviceArn,

  /// ID of the service.
  final String? serviceId,
  final String? serviceIdentifier,

  /// List of tags associated with the listener.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'defaultActions': ?switch (defaultActions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetListenerDefaultAction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'lastUpdatedAt': ?lastUpdatedAt,
      'listenerId': ?listenerId,
      'listenerIdentifier': ?listenerIdentifier,
      'name': ?name,
      'port': ?port,
      'protocol': ?protocol,
      'region': ?region,
      'serviceArn': ?serviceArn,
      'serviceId': ?serviceId,
      'serviceIdentifier': ?serviceIdentifier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      defaultActions: pulumi.decodeOptional(
        map['defaultActions'],
        (value) =>
            pulumi.decodeObjectList(value, GetListenerDefaultAction.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedAt: pulumi.decodeOptional(
        map['lastUpdatedAt'],
        pulumi.decodeString,
      ),
      listenerId: pulumi.decodeOptional(map['listenerId'], pulumi.decodeString),
      listenerIdentifier: pulumi.decodeOptional(
        map['listenerIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeOptional(map['serviceArn'], pulumi.decodeString),
      serviceId: pulumi.decodeOptional(map['serviceId'], pulumi.decodeString),
      serviceIdentifier: pulumi.decodeOptional(
        map['serviceIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
