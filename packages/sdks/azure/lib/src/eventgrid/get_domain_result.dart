// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_identity.dart';
import 'get_domain_inbound_ip_rule.dart';
import 'get_domain_input_mapping_default_value.dart';
import 'get_domain_input_mapping_field.dart';

/// Result data returned by getDomain.
class const GetDomainResult({
  /// The Endpoint associated with the EventGrid Domain.
  final String? endpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as documented below.
  final List<GetDomainIdentity>? identities,

  /// One or more `inboundIpRule` blocks as defined below.
  final List<GetDomainInboundIpRule>? inboundIpRules,

  /// A `inputMappingDefaultValues` block as defined below.
  final List<GetDomainInputMappingDefaultValue>? inputMappingDefaultValues,

  /// A `inputMappingFields` block as defined below.
  final List<GetDomainInputMappingField>? inputMappingFields,

  /// The schema in which incoming events will be published to this domain. Possible values are `CloudEventSchemaV1_0`, `CustomEventSchema`, or `EventGridSchema`.
  final String? inputSchema,

  /// The Azure Region in which this EventGrid Domain exists.
  final String? location,
  final String? name,

  /// The primary access key associated with the EventGrid Domain.
  final String? primaryAccessKey,

  /// Whether or not public network access is allowed for this server.
  final bool? publicNetworkAccessEnabled,
  final String? resourceGroupName,

  /// The secondary access key associated with the EventGrid Domain.
  final String? secondaryAccessKey,

  /// A mapping of tags assigned to the EventGrid Domain.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'inboundIpRules': ?switch (inboundIpRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainInboundIpRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'inputMappingDefaultValues': ?switch (inputMappingDefaultValues) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainInputMappingDefaultValue,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'inputMappingFields': ?switch (inputMappingFields) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainInputMappingField,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'inputSchema': ?inputSchema,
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
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetDomainIdentity.fromMap),
      ),
      inboundIpRules: pulumi.decodeOptional(
        map['inboundIpRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetDomainInboundIpRule.fromMap),
      ),
      inputMappingDefaultValues: pulumi.decodeOptional(
        map['inputMappingDefaultValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainInputMappingDefaultValue.fromMap,
        ),
      ),
      inputMappingFields: pulumi.decodeOptional(
        map['inputMappingFields'],
        (value) =>
            pulumi.decodeObjectList(value, GetDomainInputMappingField.fromMap),
      ),
      inputSchema: pulumi.decodeOptional(
        map['inputSchema'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryAccessKey: pulumi.decodeOptional(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptional(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
