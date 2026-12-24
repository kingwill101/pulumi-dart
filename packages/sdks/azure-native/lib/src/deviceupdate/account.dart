import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_args.dart';
import 'encryption_response.dart';
import 'location_response.dart';
import 'managed_service_identity_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Device Update account details.
///
/// Uses Azure REST API version 2023-07-01. In version 2.x of the Azure Native provider, it used API version 2023-07-01.
/// ## Import
///
/// An existing resource can be imported using its type token, name, and identifier, e.g.
///
/// ```sh
/// $ pulumi import azure-native:deviceupdate:Account contoso /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.DeviceUpdate/accounts/{accountName}
/// ```
class Account extends pulumi.CustomResource {
  /// The Azure API version of the resource.
  late final pulumi.Output<String> azureApiVersion;

  /// CMK encryption at rest properties
  late final pulumi.Output<EncryptionResponse?> encryption;

  /// API host name.
  late final pulumi.Output<String> hostName;

  /// The type of identity used for the resource.
  late final pulumi.Output<ManagedServiceIdentityResponse?> identity;

  /// The geo-location where the resource lives
  late final pulumi.Output<String> location;

  /// Device Update account primary and failover location details
  late final pulumi.Output<List<LocationResponse>> locations;

  /// The name of the resource
  late final pulumi.Output<String> name;

  /// List of private endpoint connections associated with the account.
  late final pulumi.Output<List<PrivateEndpointConnectionResponse>?>
  privateEndpointConnections;

  /// Provisioning state.
  late final pulumi.Output<String> provisioningState;

  /// Whether or not public network access is allowed for the account.
  late final pulumi.Output<String?> publicNetworkAccess;

  /// Device Update Sku
  late final pulumi.Output<String?> sku;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  late final pulumi.Output<SystemDataResponse> systemData;

  /// Resource tags.
  late final pulumi.Output<Map<String, String>?> tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  late final pulumi.Output<String> type;

  /// Creates a new [Account].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Account]. {@macro pulumi_deviceupdate_account_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Account(
    String name, {
    AccountArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure-native:deviceupdate:Account',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    azureApiVersion = registerOutput<String>('azureApiVersion');
    encryption = registerOutput<EncryptionResponse?>(
      'encryption',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, EncryptionResponse.fromMap),
    );
    hostName = registerOutput<String>('hostName');
    identity = registerOutput<ManagedServiceIdentityResponse?>(
      'identity',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ManagedServiceIdentityResponse.fromMap,
      ),
    );
    location = registerOutput<String>('location');
    locations = registerOutput<List<LocationResponse>>(
      'locations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, LocationResponse.fromMap),
      ),
    );
    this.name = registerOutput<String>('name');
    privateEndpointConnections =
        registerOutput<List<PrivateEndpointConnectionResponse>?>(
          'privateEndpointConnections',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              PrivateEndpointConnectionResponse.fromMap,
            ),
          ),
        );
    provisioningState = registerOutput<String>('provisioningState');
    publicNetworkAccess = registerOutput<String?>('publicNetworkAccess');
    sku = registerOutput<String?>('sku');
    systemData = registerOutput<SystemDataResponse>(
      'systemData',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, SystemDataResponse.fromMap),
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [Account] resource.
  Account.reference(String urn)
    : super(
        'azure-native:deviceupdate:Account',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    azureApiVersion = registerOutput<String>('azureApiVersion');
    encryption = registerOutput<EncryptionResponse?>(
      'encryption',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, EncryptionResponse.fromMap),
    );
    hostName = registerOutput<String>('hostName');
    identity = registerOutput<ManagedServiceIdentityResponse?>(
      'identity',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ManagedServiceIdentityResponse.fromMap,
      ),
    );
    location = registerOutput<String>('location');
    locations = registerOutput<List<LocationResponse>>(
      'locations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, LocationResponse.fromMap),
      ),
    );
    name = registerOutput<String>('name');
    privateEndpointConnections =
        registerOutput<List<PrivateEndpointConnectionResponse>?>(
          'privateEndpointConnections',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              PrivateEndpointConnectionResponse.fromMap,
            ),
          ),
        );
    provisioningState = registerOutput<String>('provisioningState');
    publicNetworkAccess = registerOutput<String?>('publicNetworkAccess');
    sku = registerOutput<String?>('sku');
    systemData = registerOutput<SystemDataResponse>(
      'systemData',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, SystemDataResponse.fromMap),
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
  }
}
