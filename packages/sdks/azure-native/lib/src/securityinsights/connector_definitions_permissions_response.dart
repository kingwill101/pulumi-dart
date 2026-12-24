// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_definitions_resource_provider_response.dart';
import 'custom_permission_details_response.dart';

/// The required Permissions for the connector.
class const ConnectorDefinitionsPermissionsResponse({
  /// Gets or sets the customs permissions required for the user to create connections.
  final pulumi.Input<List<CustomPermissionDetailsResponse>?>? customs,

  /// Gets or sets the required licenses for the user to create connections.
  final pulumi.Input<List<String>?>? licenses,

  /// Gets or sets the resource provider permissions required for the user to create connections.
  final pulumi.Input<List<ConnectorDefinitionsResourceProviderResponse>?>?
  resourceProvider,

  /// Gets or sets the required tenant permissions for the connector.
  final pulumi.Input<List<String>?>? tenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customs':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomPermissionDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            customs,
            (value) =>
                pulumi.Input.encodeList<
                  CustomPermissionDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'licenses': ?licenses,
      'resourceProvider':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectorDefinitionsResourceProviderResponse>,
            List<Map<String, dynamic>>
          >(
            resourceProvider,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectorDefinitionsResourceProviderResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tenant': ?tenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customs: pulumi.decodeOptionalInput(
        map['customs'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomPermissionDetailsResponse.fromMap,
        ),
      ),
      licenses: pulumi.decodeOptionalInput(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceProvider: pulumi.decodeOptionalInput(
        map['resourceProvider'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectorDefinitionsResourceProviderResponse.fromMap,
        ),
      ),
      tenant: pulumi.decodeOptionalInput(
        map['tenant'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
