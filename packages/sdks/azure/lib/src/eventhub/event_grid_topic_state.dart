// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_grid_topic_identity.dart';
import 'event_grid_topic_inbound_ip_rule.dart';
import 'event_grid_topic_input_mapping_default_values.dart';
import 'event_grid_topic_input_mapping_fields.dart';

/// Input properties used for looking up and filtering EventGridTopic resources.
class const EventGridTopicState({
  /// The Endpoint associated with the EventGrid Topic.
  final pulumi.Input<String?>? endpoint,

  /// An `identity` block as defined below.
  final pulumi.Input<EventGridTopicIdentity?>? identity,

  /// One or more `inboundIpRule` blocks as defined below.
  final pulumi.Input<List<EventGridTopicInboundIpRule>?>? inboundIpRules,

  /// A `inputMappingDefaultValues` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<EventGridTopicInputMappingDefaultValues?>?
  inputMappingDefaultValues,

  /// A `inputMappingFields` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<EventGridTopicInputMappingFields?>? inputMappingFields,

  /// Specifies the schema in which incoming events will be published to this domain. Allowed values are `CloudEventSchemaV1_0`, `CustomEventSchema`, or `EventGridSchema`. Defaults to `EventGridSchema`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? inputSchema,

  /// Whether local authentication methods is enabled for the EventGrid Topic. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the EventGrid Topic resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Primary Shared Access Key associated with the EventGrid Topic.
  final pulumi.Input<String?>? primaryAccessKey,

  /// Whether or not public network access is allowed for this server. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the resource group in which the EventGrid Topic exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Secondary Shared Access Key associated with the EventGrid Topic.
  final pulumi.Input<String?>? secondaryAccessKey,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EventGridTopicIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'inboundIpRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventGridTopicInboundIpRule>,
            List<Map<String, dynamic>>
          >(
            inboundIpRules,
            (value) =>
                pulumi.Input.encodeList<
                  EventGridTopicInboundIpRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputMappingDefaultValues':
          ?pulumi.Input.mapOptionalInputValue<
            EventGridTopicInputMappingDefaultValues,
            Map<String, dynamic>
          >(inputMappingDefaultValues, (value) => value.toMap()),
      'inputMappingFields':
          ?pulumi.Input.mapOptionalInputValue<
            EventGridTopicInputMappingFields,
            Map<String, dynamic>
          >(inputMappingFields, (value) => value.toMap()),
      'inputSchema': ?inputSchema,
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'name': ?name,
      'primaryAccessKey': ?primaryAccessKey,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': ?resourceGroupName,
      'secondaryAccessKey': ?secondaryAccessKey,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EventGridTopicIdentity.fromMap,
      ),
      inboundIpRules: pulumi.decodeOptionalInput(
        map['inboundIpRules'],
        (value) =>
            pulumi.decodeObjectList(value, EventGridTopicInboundIpRule.fromMap),
      ),
      inputMappingDefaultValues: pulumi.decodeOptionalObjectInput(
        map['inputMappingDefaultValues'],
        EventGridTopicInputMappingDefaultValues.fromMap,
      ),
      inputMappingFields: pulumi.decodeOptionalObjectInput(
        map['inputMappingFields'],
        EventGridTopicInputMappingFields.fromMap,
      ),
      inputSchema: pulumi.decodeOptionalInput(
        map['inputSchema'],
        pulumi.decodeString,
      ),
      localAuthEnabled: pulumi.decodeOptionalInput(
        map['localAuthEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryAccessKey: pulumi.decodeOptionalInput(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptionalInput(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
