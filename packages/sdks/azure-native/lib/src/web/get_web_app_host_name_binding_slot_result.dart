// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebAppHostNameBindingSlot.
class const GetWebAppHostNameBindingSlotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure resource name.
  final String? azureResourceName,

  /// Azure resource type.
  final String? azureResourceType,

  /// Custom DNS record type.
  final String? customHostNameDnsRecordType,

  /// Fully qualified ARM domain resource URI.
  final String? domainId,

  /// Hostname type.
  final String? hostNameType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// App Service app name.
  final String? siteName,

  /// SSL type
  final String? sslState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// SSL certificate thumbprint
  final String? thumbprint,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Virtual IP address assigned to the hostname if IP based SSL is enabled.
  final String? virtualIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureResourceName': ?azureResourceName,
      'azureResourceType': ?azureResourceType,
      'customHostNameDnsRecordType': ?customHostNameDnsRecordType,
      'domainId': ?domainId,
      'hostNameType': ?hostNameType,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'siteName': ?siteName,
      'sslState': ?sslState,
      'systemData': ?systemData?.toMap(),
      'thumbprint': ?thumbprint,
      'type': ?type,
      'virtualIP': ?virtualIP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureResourceName: pulumi.decodeOptional(
        map['azureResourceName'],
        pulumi.decodeString,
      ),
      azureResourceType: pulumi.decodeOptional(
        map['azureResourceType'],
        pulumi.decodeString,
      ),
      customHostNameDnsRecordType: pulumi.decodeOptional(
        map['customHostNameDnsRecordType'],
        pulumi.decodeString,
      ),
      domainId: pulumi.decodeOptional(map['domainId'], pulumi.decodeString),
      hostNameType: pulumi.decodeOptional(
        map['hostNameType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      siteName: pulumi.decodeOptional(map['siteName'], pulumi.decodeString),
      sslState: pulumi.decodeOptional(map['sslState'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualIP: pulumi.decodeOptional(map['virtualIP'], pulumi.decodeString),
    );
  }
}
