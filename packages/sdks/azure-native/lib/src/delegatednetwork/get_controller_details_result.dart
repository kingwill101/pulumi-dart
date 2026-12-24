// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getControllerDetails.
class GetControllerDetailsResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// dnc application id should be used by customer to authenticate with dnc gateway.
  final String? dncAppId;

  /// dnc endpoint url that customers can use to connect to
  final String? dncEndpoint;

  /// tenant id of dnc application id
  final String? dncTenantId;

  /// An identifier that represents the resource.
  final String? id;

  /// Location of the resource.
  final String? location;

  /// The name of the resource.
  final String? name;

  /// The current state of dnc controller resource.
  final String? provisioningState;

  /// The purpose of the dnc controller resource.
  final String? purpose;

  /// Resource guid.
  final String? resourceGuid;

  /// The resource tags.
  final Map<String, String>? tags;

  /// The type of resource.
  final String? type;

  /// Creates a new [GetControllerDetailsResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [dncAppId] dnc application id should be used by customer to authenticate with dnc gateway.
  /// [dncEndpoint] dnc endpoint url that customers can use to connect to
  /// [dncTenantId] tenant id of dnc application id
  /// [id] An identifier that represents the resource.
  /// [location] Location of the resource.
  /// [name] The name of the resource.
  /// [provisioningState] The current state of dnc controller resource.
  /// [purpose] The purpose of the dnc controller resource.
  /// [resourceGuid] Resource guid.
  /// [tags] The resource tags.
  /// [type] The type of resource.
  new({
    this.azureApiVersion,
    this.dncAppId,
    this.dncEndpoint,
    this.dncTenantId,
    this.id,
    this.location,
    this.name,
    this.provisioningState,
    String? purpose,
    this.resourceGuid,
    this.tags,
    this.type,
  }) : purpose = purpose ?? 'prod';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dncAppId': ?dncAppId,
      'dncEndpoint': ?dncEndpoint,
      'dncTenantId': ?dncTenantId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'purpose': ?purpose,
      'resourceGuid': ?resourceGuid,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dncAppId: pulumi.decodeOptional(map['dncAppId'], pulumi.decodeString),
      dncEndpoint: pulumi.decodeOptional(
        map['dncEndpoint'],
        pulumi.decodeString,
      ),
      dncTenantId: pulumi.decodeOptional(
        map['dncTenantId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      purpose: pulumi.decodeOptional(map['purpose'], pulumi.decodeString),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
