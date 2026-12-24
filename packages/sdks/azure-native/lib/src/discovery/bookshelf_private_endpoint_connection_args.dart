// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_properties.dart';

/// {@template pulumi_discovery_bookshelf_private_endpoint_connection_args_doc}
/// The set of arguments for BookshelfPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_discovery_bookshelf_private_endpoint_connection_args_doc}
class const BookshelfPrivateEndpointConnectionArgs({
  /// The name of the Bookshelf
  required final pulumi.Input<String> bookshelfName,

  /// The name of the private endpoint connection associated with the Azure resource.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<PrivateEndpointConnectionProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bookshelfName': bookshelfName,
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointConnectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bookshelfName: pulumi.decodeInput(
        map['bookshelfName'],
        pulumi.decodeString,
      ),
      privateEndpointConnectionName: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        PrivateEndpointConnectionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
