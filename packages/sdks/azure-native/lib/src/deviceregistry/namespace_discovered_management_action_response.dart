// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the action properties.
class NamespaceDiscoveredManagementActionResponse {
  /// Stringified JSON that contains connector-specific configuration for the action.
  final pulumi.Input<String?>? actionConfiguration;

  /// The type of the action.
  final pulumi.Input<String?>? actionType;

  /// Timestamp (in UTC) indicating when the management action was added or modified.
  final pulumi.Input<String?>? lastUpdatedOn;

  /// Name of the action.
  final pulumi.Input<String> name;

  /// The target URI on which a client can invoke the specific action.
  final pulumi.Input<String> targetUri;

  /// Response timeout for the action.
  final pulumi.Input<int?>? timeoutInSeconds;

  /// The MQTT topic path on which a client will receive the request for the action.
  final pulumi.Input<String?>? topic;

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef;

  /// Creates a new [NamespaceDiscoveredManagementActionResponse].
  /// [actionConfiguration] Stringified JSON that contains connector-specific configuration for the action.
  /// [actionType] The type of the action.
  /// [lastUpdatedOn] Timestamp (in UTC) indicating when the management action was added or modified.
  /// [name] Name of the action.
  /// [targetUri] The target URI on which a client can invoke the specific action.
  /// [timeoutInSeconds] Response timeout for the action.
  /// [topic] The MQTT topic path on which a client will receive the request for the action.
  /// [typeRef] URI or type definition ID.
  new({
    this.actionConfiguration,
    pulumi.Input<String?>? actionType,
    this.lastUpdatedOn,
    required this.name,
    required this.targetUri,
    this.timeoutInSeconds,
    this.topic,
    this.typeRef,
  }) : actionType = actionType ?? pulumi.Input.fromValue('Call');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionConfiguration': ?actionConfiguration,
      'actionType': ?actionType,
      'lastUpdatedOn': ?lastUpdatedOn,
      'name': name,
      'targetUri': targetUri,
      'timeoutInSeconds': ?timeoutInSeconds,
      'topic': ?topic,
      'typeRef': ?typeRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionConfiguration: pulumi.decodeOptionalInput(
        map['actionConfiguration'],
        pulumi.decodeString,
      ),
      actionType: pulumi.decodeOptionalInput(
        map['actionType'],
        pulumi.decodeString,
      ),
      lastUpdatedOn: pulumi.decodeOptionalInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetUri: pulumi.decodeInput(map['targetUri'], pulumi.decodeString),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}
