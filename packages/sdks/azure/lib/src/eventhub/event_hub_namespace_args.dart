// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_hub_namespace_identity.dart';
import 'event_hub_namespace_network_rulesets.dart';

/// {@template pulumi_eventhub_event_hub_namespace_event_hub_namespace_args_doc}
/// The set of arguments for EventHubNamespace.
/// {@endtemplate}
/// {@macro pulumi_eventhub_event_hub_namespace_event_hub_namespace_args_doc}
class const EventHubNamespaceArgs({
  /// Is Auto Inflate enabled for the EventHub Namespace?
  final pulumi.Input<bool?>? autoInflateEnabled,

  /// Specifies the Capacity / Throughput Units for a `Standard` SKU namespace. Default capacity has a maximum of `2`, but can be increased in blocks of 2 on a committed purchase basis. Defaults to `1`.
  final pulumi.Input<int?>? capacity,

  /// Specifies the ID of the EventHub Dedicated Cluster where this Namespace should created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? dedicatedClusterId,

  /// An `identity` block as defined below.
  final pulumi.Input<EventHubNamespaceIdentity?>? identity,

  /// Is SAS authentication enabled for the EventHub Namespace? Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the maximum number of throughput units when Auto Inflate is Enabled. Valid values range from `1` - `40`.
  final pulumi.Input<int?>? maximumThroughputUnits,

  /// The minimum supported TLS version for this EventHub Namespace. Valid values are: `1.0`, `1.1` and `1.2`. Defaults to `1.2`.
  ///
  /// &gt; **Note:** Azure Services will require TLS 1.2+ by August 2025, please see this [announcement](https://azure.microsoft.com/en-us/updates/v2/update-retirement-tls1-0-tls1-1-versions-azure-services/) for more.
  final pulumi.Input<String?>? minimumTlsVersion,

  /// Specifies the name of the EventHub Namespace resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `networkRulesets` block as defined below.
  final pulumi.Input<EventHubNamespaceNetworkRulesets?>? networkRulesets,

  /// Is public network access enabled for the EventHub Namespace? Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the resource group in which to create the namespace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Defines which tier to use. Valid options are `Basic`, `Standard`, and `Premium`. Please note that setting this field to `Premium` will force the creation of a new resource.
  required final pulumi.Input<String> sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoInflateEnabled': ?autoInflateEnabled,
      'capacity': ?capacity,
      'dedicatedClusterId': ?dedicatedClusterId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EventHubNamespaceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'maximumThroughputUnits': ?maximumThroughputUnits,
      'minimumTlsVersion': ?minimumTlsVersion,
      'name': ?name,
      'networkRulesets':
          ?pulumi.Input.mapOptionalInputValue<
            EventHubNamespaceNetworkRulesets,
            Map<String, dynamic>
          >(networkRulesets, (value) => value.toMap()),
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'sku': sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoInflateEnabled: pulumi.decodeOptionalInput(
        map['autoInflateEnabled'],
        pulumi.decodeBool,
      ),
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      dedicatedClusterId: pulumi.decodeOptionalInput(
        map['dedicatedClusterId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EventHubNamespaceIdentity.fromMap,
      ),
      localAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumThroughputUnits: pulumi.decodeOptionalInput(
        map['maximumThroughputUnits'],
        pulumi.decodeInt,
      ),
      minimumTlsVersion: pulumi.decodeOptionalInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkRulesets: pulumi.decodeOptionalObjectInput(
        map['networkRulesets'],
        EventHubNamespaceNetworkRulesets.fromMap,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
