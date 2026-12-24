// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_bot_properties.dart';
import 'identity.dart';
import 'sku.dart';

/// {@template pulumi_healthbot_bot_args_doc}
/// The set of arguments for Bot.
/// {@endtemplate}
/// {@macro pulumi_healthbot_bot_args_doc}
class const BotArgs({
  /// The name of the Bot resource.
  final pulumi.Input<String?>? botName,

  /// The identity of the Azure Health Bot.
  final pulumi.Input<Identity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The set of properties specific to Azure Health Bot resource.
  final pulumi.Input<HealthBotProperties?>? properties,

  /// The name of the Bot resource group in the user subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// SKU of the Azure Health Bot.
  required final pulumi.Input<Sku> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': ?botName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            HealthBotProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeOptionalInput(map['botName'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        HealthBotProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
