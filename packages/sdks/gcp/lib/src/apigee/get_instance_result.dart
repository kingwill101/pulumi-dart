// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_access_logging_config.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  final List<GetInstanceAccessLoggingConfig>? accessLoggingConfigs,
  final List<String>? consumerAcceptLists,
  final String? deletionPolicy,
  final String? description,
  final String? diskEncryptionKeyName,
  final String? displayName,

  /// The hostname or IP address of the exposed Apigee endpoint. [3]
  final String? host,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The IP range used by the instance. [3]
  final String? ipRange,

  /// The GCP region where the instance resides. [3]
  final String? location,
  final String? name,
  final String? orgId,
  final String? peeringCidrRange,

  /// The port number of the exposed Apigee endpoint. [3]
  final String? port,

  /// The PSC service attachment for the instance. [3]
  final String? serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLoggingConfigs': ?switch (accessLoggingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceAccessLoggingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'consumerAcceptLists': ?consumerAcceptLists,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'diskEncryptionKeyName': ?diskEncryptionKeyName,
      'displayName': ?displayName,
      'host': ?host,
      'id': ?id,
      'ipRange': ?ipRange,
      'location': ?location,
      'name': ?name,
      'orgId': ?orgId,
      'peeringCidrRange': ?peeringCidrRange,
      'port': ?port,
      'serviceAttachment': ?serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLoggingConfigs: pulumi.decodeOptional(
        map['accessLoggingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAccessLoggingConfig.fromMap,
        ),
      ),
      consumerAcceptLists: pulumi.decodeOptional(
        map['consumerAcceptLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      diskEncryptionKeyName: pulumi.decodeOptional(
        map['diskEncryptionKeyName'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipRange: pulumi.decodeOptional(map['ipRange'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptional(map['orgId'], pulumi.decodeString),
      peeringCidrRange: pulumi.decodeOptional(
        map['peeringCidrRange'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeString),
      serviceAttachment: pulumi.decodeOptional(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
