// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_authorization_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPartnerConfiguration.
class const GetPartnerConfigurationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Location of the resource.
  final String? location,

  /// Name of the resource.
  final String? name,

  /// The details of authorized partners.
  final PartnerAuthorizationResponse? partnerAuthorization,

  /// Provisioning state of the partner configuration.
  final String? provisioningState,

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData,

  /// Tags of the resource.
  final Map<String, String>? tags,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'partnerAuthorization': ?partnerAuthorization?.toMap(),
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerAuthorization: pulumi.decodeNullableObject(
        map['partnerAuthorization'],
        PartnerAuthorizationResponse.fromMap,
      ),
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
    );
  }
}
