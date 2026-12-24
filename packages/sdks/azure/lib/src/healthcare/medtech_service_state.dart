// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'medtech_service_identity.dart';

/// Input properties used for looking up and filtering MedtechService resources.
class const MedtechServiceState({
  /// Specifies the Device Mappings of the Med Tech Service.
  final pulumi.Input<String?>? deviceMappingJson,

  /// Specifies the Consumer Group of the Event Hub to connect to.
  final pulumi.Input<String?>? eventhubConsumerGroupName,

  /// Specifies the name of the Event Hub to connect to.
  final pulumi.Input<String?>? eventhubName,

  /// Specifies the namespace name of the Event Hub to connect to.
  final pulumi.Input<String?>? eventhubNamespaceName,

  /// An `identity` block as defined below.
  final pulumi.Input<MedtechServiceIdentity?>? identity,

  /// Specifies the Azure Region where the Healthcare Med Tech Service should be created. Changing this forces a new Healthcare Med Tech Service to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Healthcare Med Tech Service. Changing this forces a new Healthcare Med Tech Service to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags to assign to the Healthcare Med Tech Service.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the id of the Healthcare Workspace where the Healthcare Med Tech Service should exist. Changing this forces a new Healthcare Med Tech Service to be created.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceMappingJson': ?deviceMappingJson,
      'eventhubConsumerGroupName': ?eventhubConsumerGroupName,
      'eventhubName': ?eventhubName,
      'eventhubNamespaceName': ?eventhubNamespaceName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            MedtechServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceMappingJson: pulumi.decodeOptionalInput(
        map['deviceMappingJson'],
        pulumi.decodeString,
      ),
      eventhubConsumerGroupName: pulumi.decodeOptionalInput(
        map['eventhubConsumerGroupName'],
        pulumi.decodeString,
      ),
      eventhubName: pulumi.decodeOptionalInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      eventhubNamespaceName: pulumi.decodeOptionalInput(
        map['eventhubNamespaceName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        MedtechServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
