// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'io_thub_cloud_to_device.dart';
import 'io_thub_endpoint.dart';
import 'io_thub_enrichment.dart';
import 'io_thub_fallback_route.dart';
import 'io_thub_file_upload.dart';
import 'io_thub_identity.dart';
import 'io_thub_network_rule_set.dart';
import 'io_thub_route.dart';
import 'io_thub_sku.dart';

/// {@template pulumi_iot_io_thub_io_thub_args_doc}
/// The set of arguments for IoTHub.
/// {@endtemplate}
/// {@macro pulumi_iot_io_thub_io_thub_args_doc}
class const IoTHubArgs({
  final pulumi.Input<IoTHubCloudToDevice?>? cloudToDevice,

  /// An `endpoint` block as defined below.
  final pulumi.Input<List<IoTHubEndpoint>?>? endpoints,
  final pulumi.Input<List<IoTHubEnrichment>?>? enrichments,

  /// The number of device-to-cloud partitions used by backing event hubs. Must be between `2` and `128`. Defaults to `4`.
  final pulumi.Input<int?>? eventHubPartitionCount,

  /// The event hub retention to use in days. Must be between `1` and `7`. Defaults to `1`.
  final pulumi.Input<int?>? eventHubRetentionInDays,

  /// A `fallbackRoute` block as defined below. If the fallback route is enabled, messages that don't match any of the supplied routes are automatically sent to this route. Defaults to messages/events.
  ///
  /// &gt; **Note:** If `fallbackRoute` isn't explicitly specified, the fallback route wouldn't be enabled by default.
  final pulumi.Input<IoTHubFallbackRoute?>? fallbackRoute,

  /// A `fileUpload` block as defined below.
  final pulumi.Input<IoTHubFileUpload?>? fileUpload,

  /// An `identity` block as defined below.
  final pulumi.Input<IoTHubIdentity?>? identity,

  /// If false, SAS tokens with Iot hub scoped SAS keys cannot be used for authentication. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// Specifies the supported Azure location where the resource has to be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? minTlsVersion,

  /// Specifies the name of the IotHub resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `networkRuleSet` block as defined below.
  final pulumi.Input<List<IoTHubNetworkRuleSet>?>? networkRuleSets,
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the resource group under which the IotHub resource has to be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<List<IoTHubRoute>?>? routes,

  /// A `sku` block as defined below.
  required final pulumi.Input<IoTHubSku> sku,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudToDevice':
          ?pulumi.Input.mapOptionalInputValue<
            IoTHubCloudToDevice,
            Map<String, dynamic>
          >(cloudToDevice, (value) => value.toMap()),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<IoTHubEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<IoTHubEndpoint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'enrichments':
          ?pulumi.Input.mapOptionalInputValue<
            List<IoTHubEnrichment>,
            List<Map<String, dynamic>>
          >(
            enrichments,
            (value) =>
                pulumi.Input.encodeList<IoTHubEnrichment, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'eventHubPartitionCount': ?eventHubPartitionCount,
      'eventHubRetentionInDays': ?eventHubRetentionInDays,
      'fallbackRoute':
          ?pulumi.Input.mapOptionalInputValue<
            IoTHubFallbackRoute,
            Map<String, dynamic>
          >(fallbackRoute, (value) => value.toMap()),
      'fileUpload':
          ?pulumi.Input.mapOptionalInputValue<
            IoTHubFileUpload,
            Map<String, dynamic>
          >(fileUpload, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IoTHubIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'minTlsVersion': ?minTlsVersion,
      'name': ?name,
      'networkRuleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<IoTHubNetworkRuleSet>,
            List<Map<String, dynamic>>
          >(
            networkRuleSets,
            (value) =>
                pulumi.Input.encodeList<
                  IoTHubNetworkRuleSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<IoTHubRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<IoTHubRoute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sku': pulumi.Input.mapInputValue<IoTHubSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudToDevice: pulumi.decodeOptionalObjectInput(
        map['cloudToDevice'],
        IoTHubCloudToDevice.fromMap,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, IoTHubEndpoint.fromMap),
      ),
      enrichments: pulumi.decodeOptionalInput(
        map['enrichments'],
        (value) => pulumi.decodeObjectList(value, IoTHubEnrichment.fromMap),
      ),
      eventHubPartitionCount: pulumi.decodeOptionalInput(
        map['eventHubPartitionCount'],
        pulumi.decodeInt,
      ),
      eventHubRetentionInDays: pulumi.decodeOptionalInput(
        map['eventHubRetentionInDays'],
        pulumi.decodeInt,
      ),
      fallbackRoute: pulumi.decodeOptionalObjectInput(
        map['fallbackRoute'],
        IoTHubFallbackRoute.fromMap,
      ),
      fileUpload: pulumi.decodeOptionalObjectInput(
        map['fileUpload'],
        IoTHubFileUpload.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IoTHubIdentity.fromMap,
      ),
      localAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minTlsVersion: pulumi.decodeOptionalInput(
        map['minTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkRuleSets: pulumi.decodeOptionalInput(
        map['networkRuleSets'],
        (value) => pulumi.decodeObjectList(value, IoTHubNetworkRuleSet.fromMap),
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, IoTHubRoute.fromMap),
      ),
      sku: pulumi.decodeObjectInput(map['sku'], IoTHubSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
