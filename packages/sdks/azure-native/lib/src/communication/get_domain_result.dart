// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_properties_verification_records_response.dart';
import 'domain_properties_verification_states_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDomain.
class const GetDomainResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The location where the Domains resource data is stored at rest.
  final String? dataLocation,

  /// Describes how a Domains resource is being managed.
  final String? domainManagement,

  /// P2 sender domain that is displayed to the email recipients [RFC 5322].
  final String? fromSenderDomain,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// P1 sender domain that is present on the email envelope [RFC 5321].
  final String? mailFromSenderDomain,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Describes whether user engagement tracking is enabled or disabled.
  final String? userEngagementTracking,

  /// List of DnsRecord
  final DomainPropertiesVerificationRecordsResponse? verificationRecords,

  /// List of VerificationStatusRecord
  final DomainPropertiesVerificationStatesResponse? verificationStates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataLocation': ?dataLocation,
      'domainManagement': ?domainManagement,
      'fromSenderDomain': ?fromSenderDomain,
      'id': ?id,
      'location': ?location,
      'mailFromSenderDomain': ?mailFromSenderDomain,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'userEngagementTracking': ?userEngagementTracking,
      'verificationRecords': ?verificationRecords?.toMap(),
      'verificationStates': ?verificationStates?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataLocation: pulumi.decodeOptional(
        map['dataLocation'],
        pulumi.decodeString,
      ),
      domainManagement: pulumi.decodeOptional(
        map['domainManagement'],
        pulumi.decodeString,
      ),
      fromSenderDomain: pulumi.decodeOptional(
        map['fromSenderDomain'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mailFromSenderDomain: pulumi.decodeOptional(
        map['mailFromSenderDomain'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userEngagementTracking: pulumi.decodeOptional(
        map['userEngagementTracking'],
        pulumi.decodeString,
      ),
      verificationRecords: pulumi.decodeNullableObject(
        map['verificationRecords'],
        DomainPropertiesVerificationRecordsResponse.fromMap,
      ),
      verificationStates: pulumi.decodeNullableObject(
        map['verificationStates'],
        DomainPropertiesVerificationStatesResponse.fromMap,
      ),
    );
  }
}
