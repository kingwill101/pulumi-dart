// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aiservices_customer_managed_key.dart';
import 'aiservices_identity.dart';
import 'aiservices_network_acls.dart';
import 'aiservices_storage.dart';

/// Input properties used for looking up and filtering AIServices resources.
class const AIServicesState({
  /// The subdomain name used for token-based authentication. This property is required when `networkAcls` is specified. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** If you do not specify a `customSubdomainName` then you will not be able to attach a Private Endpoint to the resource.
  final pulumi.Input<String?>? customSubdomainName,

  /// A `customerManagedKey` block as documented below.
  final pulumi.Input<AIServicesCustomerManagedKey?>? customerManagedKey,

  /// The endpoint used to connect to the AI Services Account.
  final pulumi.Input<String?>? endpoint,

  /// List of FQDNs allowed for the AI Services Account.
  final pulumi.Input<List<String>?>? fqdns,

  /// An `identity` block as defined below.
  final pulumi.Input<AIServicesIdentity?>? identity,

  /// Whether local authentication is enabled for the AI Services Account. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the AI Services Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `networkAcls` block as defined below. When this property is specified, `customSubdomainName` is also required to be set.
  final pulumi.Input<AIServicesNetworkAcls?>? networkAcls,

  /// Whether outbound network access is restricted for the AI Services Account. Defaults to `false`.
  final pulumi.Input<bool?>? outboundNetworkAccessRestricted,

  /// A primary access key which can be used to connect to the AI Services Account.
  final pulumi.Input<String?>? primaryAccessKey,

  /// Whether public network access is allowed for the AI Services Account. Possible values are `Enabled` and `Disabled`. Defaults to `Enabled`.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The name of the resource group in which the AI Services Account is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The secondary access key which can be used to connect to the AI Services Account.
  final pulumi.Input<String?>? secondaryAccessKey,

  /// Specifies the SKU Name for this AI Services Account. Possible values are `F0`, `F1`, `S0`, `S`, `S1`, `S2`, `S3`, `S4`, `S5`, `S6`, `P0`, `P1`, `P2`, `E0` and `DC0`.
  ///
  /// &gt; **Note:** SKU `DC0` is the commitment tier for AI Services Account containers running in disconnected environments. You must obtain approval from Microsoft by submitting the [request form](https://aka.ms/csdisconnectedcontainers) first, before you can use this SKU. More information on [Purchase a commitment plan to use containers in disconnected environments](https://learn.microsoft.com/en-us/azure/cognitive-services/containers/disconnected-containers?tabs=stt#purchase-a-commitment-plan-to-use-containers-in-disconnected-environments).
  final pulumi.Input<String?>? skuName,

  /// A `storage` block as defined below.
  final pulumi.Input<List<AIServicesStorage>?>? storages,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSubdomainName': ?customSubdomainName,
      'customerManagedKey':
          ?pulumi.Input.mapOptionalInputValue<
            AIServicesCustomerManagedKey,
            Map<String, dynamic>
          >(customerManagedKey, (value) => value.toMap()),
      'endpoint': ?endpoint,
      'fqdns': ?fqdns,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AIServicesIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'name': ?name,
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            AIServicesNetworkAcls,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'outboundNetworkAccessRestricted': ?outboundNetworkAccessRestricted,
      'primaryAccessKey': ?primaryAccessKey,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': ?resourceGroupName,
      'secondaryAccessKey': ?secondaryAccessKey,
      'skuName': ?skuName,
      'storages':
          ?pulumi.Input.mapOptionalInputValue<
            List<AIServicesStorage>,
            List<Map<String, dynamic>>
          >(
            storages,
            (value) =>
                pulumi.Input.encodeList<
                  AIServicesStorage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSubdomainName: pulumi.decodeOptionalInput(
        map['customSubdomainName'],
        pulumi.decodeString,
      ),
      customerManagedKey: pulumi.decodeOptionalObjectInput(
        map['customerManagedKey'],
        AIServicesCustomerManagedKey.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AIServicesIdentity.fromMap,
      ),
      localAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        AIServicesNetworkAcls.fromMap,
      ),
      outboundNetworkAccessRestricted: pulumi.decodeOptionalInput(
        map['outboundNetworkAccessRestricted'],
        pulumi.decodeBool,
      ),
      primaryAccessKey: pulumi.decodeOptionalInput(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptionalInput(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      storages: pulumi.decodeOptionalInput(
        map['storages'],
        (value) => pulumi.decodeObjectList(value, AIServicesStorage.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
