// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_medtech_service_identity.dart';

/// Result data returned by getMedtechService.
class const GetMedtechServiceResult({
  /// The Device Mappings of the Med Tech Service.
  final String? deviceMappingJson,

  /// The Consumer Group of the Event Hub of the Healthcare Med Tech Service.
  final String? eventhubConsumerGroupName,

  /// The name of the Event Hub of the Healthcare Med Tech Service.
  final String? eventhubName,

  /// The namespace name of the Event Hub of the Healthcare Med Tech Service.
  final String? eventhubNamespaceName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The `identity` block as defined below.
  final List<GetMedtechServiceIdentity>? identities,
  final String? name,
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceMappingJson': ?deviceMappingJson,
      'eventhubConsumerGroupName': ?eventhubConsumerGroupName,
      'eventhubName': ?eventhubName,
      'eventhubNamespaceName': ?eventhubNamespaceName,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMedtechServiceIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceMappingJson: pulumi.decodeOptional(
        map['deviceMappingJson'],
        pulumi.decodeString,
      ),
      eventhubConsumerGroupName: pulumi.decodeOptional(
        map['eventhubConsumerGroupName'],
        pulumi.decodeString,
      ),
      eventhubName: pulumi.decodeOptional(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      eventhubNamespaceName: pulumi.decodeOptional(
        map['eventhubNamespaceName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetMedtechServiceIdentity.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
