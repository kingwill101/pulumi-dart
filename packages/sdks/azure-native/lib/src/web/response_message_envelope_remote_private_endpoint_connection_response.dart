// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_plan_response.dart';
import 'error_entity_response.dart';
import 'managed_service_identity_response.dart';
import 'remote_private_endpoint_connection_response.dart';
import 'sku_description_response.dart';

/// Message envelope that contains the common Azure resource manager properties and the resource provider specific content.
class const ResponseMessageEnvelopeRemotePrivateEndpointConnectionResponse({
  /// Azure-AsyncOperation Error info.
  final pulumi.Input<ErrorEntityResponse?>? error,

  /// Resource Id. Typically ID is populated only for responses to GET requests. Caller is responsible for passing in this
  /// value for GET requests only.
  /// For example: /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupId}/providers/Microsoft.Web/sites/{sitename}
  final pulumi.Input<String?>? id,

  /// MSI resource
  final pulumi.Input<ManagedServiceIdentityResponse?>? identity,

  /// Geographical region resource belongs to e.g. SouthCentralUS, SouthEastAsia.
  final pulumi.Input<String?>? location,

  /// Name of resource.
  final pulumi.Input<String?>? name,

  /// Azure resource manager plan.
  final pulumi.Input<ArmPlanResponse?>? plan,

  /// Resource specific properties.
  final pulumi.Input<RemotePrivateEndpointConnectionResponse?>? properties,

  /// SKU description of the resource.
  final pulumi.Input<SkuDescriptionResponse?>? sku,

  /// Azure-AsyncOperation Status info.
  final pulumi.Input<String?>? status,

  /// Tags associated with resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of resource e.g "Microsoft.Web/sites".
  final pulumi.Input<String?>? type,

  /// Logical Availability Zones the service is hosted in
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorEntityResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            ArmPlanResponse,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RemotePrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SkuDescriptionResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ErrorEntityResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        ArmPlanResponse.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RemotePrivateEndpointConnectionResponse.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        SkuDescriptionResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
