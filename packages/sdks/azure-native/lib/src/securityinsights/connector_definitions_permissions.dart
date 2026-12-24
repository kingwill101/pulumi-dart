// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_definitions_resource_provider.dart';
import 'custom_permission_details.dart';

/// The required Permissions for the connector.
class const ConnectorDefinitionsPermissions({
  /// Gets or sets the customs permissions required for the user to create connections.
  final pulumi.Input<List<CustomPermissionDetails>?>? customs,

  /// Gets or sets the required licenses for the user to create connections.
  final pulumi.Input<List<String>?>? licenses,

  /// Gets or sets the resource provider permissions required for the user to create connections.
  final pulumi.Input<List<ConnectorDefinitionsResourceProvider>?>?
  resourceProvider,

  /// Gets or sets the required tenant permissions for the connector.
  final pulumi.Input<List<String>?>? tenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customs':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomPermissionDetails>,
            List<Map<String, dynamic>>
          >(
            customs,
            (value) =>
                pulumi.Input.encodeList<
                  CustomPermissionDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'licenses': ?licenses,
      'resourceProvider':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectorDefinitionsResourceProvider>,
            List<Map<String, dynamic>>
          >(
            resourceProvider,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectorDefinitionsResourceProvider,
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
        (value) =>
            pulumi.decodeObjectList(value, CustomPermissionDetails.fromMap),
      ),
      licenses: pulumi.decodeOptionalInput(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceProvider: pulumi.decodeOptionalInput(
        map['resourceProvider'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectorDefinitionsResourceProvider.fromMap,
        ),
      ),
      tenant: pulumi.decodeOptionalInput(
        map['tenant'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
