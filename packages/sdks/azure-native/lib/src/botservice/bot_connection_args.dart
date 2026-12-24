// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_setting_properties.dart';
import 'sku.dart';

/// {@template pulumi_botservice_bot_connection_args_doc}
/// The set of arguments for BotConnection.
/// {@endtemplate}
/// {@macro pulumi_botservice_bot_connection_args_doc}
class const BotConnectionArgs({
  /// The name of the Bot Service Connection Setting resource.
  final pulumi.Input<String?>? connectionName,

  /// Required. Gets or sets the Kind of the resource.
  final pulumi.Input<dynamic>? kind,

  /// Specifies the location of the resource.
  final pulumi.Input<String?>? location,

  /// The set of properties specific to bot channel resource
  final pulumi.Input<ConnectionSettingProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Bot resource.
  required final pulumi.Input<String> resourceName,

  /// Gets or sets the SKU of the resource.
  final pulumi.Input<Sku?>? sku,

  /// Contains resource tags defined as key/value pairs.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'kind': ?kind,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSettingProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConnectionSettingProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
