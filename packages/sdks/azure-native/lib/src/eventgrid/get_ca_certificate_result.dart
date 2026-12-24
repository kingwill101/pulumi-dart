// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getCaCertificate.
class const GetCaCertificateResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description for the CA Certificate resource.
  final String? description,

  /// Base64 encoded PEM (Privacy Enhanced Mail) format certificate data.
  final String? encodedCertificate,

  /// Certificate expiry time in UTC. This is a read-only field.
  final String? expiryTimeInUtc,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Certificate issue time in UTC. This is a read-only field.
  final String? issueTimeInUtc,

  /// Name of the resource.
  final String? name,

  /// Provisioning state of the CA Certificate resource.
  final String? provisioningState,

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'encodedCertificate': ?encodedCertificate,
      'expiryTimeInUtc': ?expiryTimeInUtc,
      'id': ?id,
      'issueTimeInUtc': ?issueTimeInUtc,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encodedCertificate: pulumi.decodeOptional(
        map['encodedCertificate'],
        pulumi.decodeString,
      ),
      expiryTimeInUtc: pulumi.decodeOptional(
        map['expiryTimeInUtc'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issueTimeInUtc: pulumi.decodeOptional(
        map['issueTimeInUtc'],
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
