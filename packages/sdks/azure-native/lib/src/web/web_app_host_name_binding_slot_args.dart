// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_type.dart';
import 'custom_host_name_dns_record_type.dart';
import 'host_name_type.dart';
import 'ssl_state.dart';

/// {@template pulumi_web_web_app_host_name_binding_slot_args_doc}
/// The set of arguments for WebAppHostNameBindingSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_host_name_binding_slot_args_doc}
class const WebAppHostNameBindingSlotArgs({
  /// Azure resource name.
  final pulumi.Input<String?>? azureResourceName,

  /// Azure resource type.
  final pulumi.Input<AzureResourceType?>? azureResourceType,

  /// Custom DNS record type.
  final pulumi.Input<CustomHostNameDnsRecordType?>? customHostNameDnsRecordType,

  /// Fully qualified ARM domain resource URI.
  final pulumi.Input<String?>? domainId,

  /// Hostname in the hostname binding.
  final pulumi.Input<String?>? hostName,

  /// Hostname type.
  final pulumi.Input<HostNameType?>? hostNameType,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// App Service app name.
  final pulumi.Input<String?>? siteName,

  /// Name of the deployment slot. If a slot is not specified, the API the named binding for the production slot.
  required final pulumi.Input<String> slot,

  /// SSL type
  final pulumi.Input<SslState?>? sslState,

  /// SSL certificate thumbprint
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureResourceName': ?azureResourceName,
      'azureResourceType':
          ?pulumi.Input.mapOptionalInputValue<AzureResourceType, String>(
            azureResourceType,
            (value) => value.wireValue,
          ),
      'customHostNameDnsRecordType':
          ?pulumi.Input.mapOptionalInputValue<
            CustomHostNameDnsRecordType,
            String
          >(customHostNameDnsRecordType, (value) => value.wireValue),
      'domainId': ?domainId,
      'hostName': ?hostName,
      'hostNameType': ?pulumi.Input.mapOptionalInputValue<HostNameType, String>(
        hostNameType,
        (value) => value.wireValue,
      ),
      'kind': ?kind,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'siteName': ?siteName,
      'slot': slot,
      'sslState': ?pulumi.Input.mapOptionalInputValue<SslState, String>(
        sslState,
        (value) => value.wireValue,
      ),
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureResourceName: pulumi.decodeOptionalInput(
        map['azureResourceName'],
        pulumi.decodeString,
      ),
      azureResourceType: pulumi.decodeEnumOptionalInput(
        map['azureResourceType'],
        AzureResourceType.fromValue,
      ),
      customHostNameDnsRecordType: pulumi.decodeEnumOptionalInput(
        map['customHostNameDnsRecordType'],
        CustomHostNameDnsRecordType.fromValue,
      ),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      hostNameType: pulumi.decodeEnumOptionalInput(
        map['hostNameType'],
        HostNameType.fromValue,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeOptionalInput(
        map['siteName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      sslState: pulumi.decodeEnumOptionalInput(
        map['sslState'],
        SslState.fromValue,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
