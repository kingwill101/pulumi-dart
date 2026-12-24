// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_domain_validation_data.dart';
import 'get_pages_domain_verification_data.dart';

/// Result data returned by getPagesDomain.
class const GetPagesDomainResult({
  /// Identifier.
  final String? accountId,

  /// Available values: "google", "letsEncrypt".
  final String? certificateAuthority,
  final String? createdOn,
  final String? domainId,

  /// Fully qualified domain name for the Pages project, such as `example.com`.
  final String? domainName,

  /// Fully qualified domain name for the Pages project, such as `example.com`.
  final String? id,

  /// Fully qualified domain name for the Pages project, such as `example.com`.
  final String? name,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  final String? projectName,

  /// Available values: "initializing", "pending", "active", "deactivated", "blocked", "error".
  final String? status,
  final GetPagesDomainValidationData? validationData,
  final GetPagesDomainVerificationData? verificationData,
  final String? zoneTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'certificateAuthority': ?certificateAuthority,
      'createdOn': ?createdOn,
      'domainId': ?domainId,
      'domainName': ?domainName,
      'id': ?id,
      'name': ?name,
      'projectName': ?projectName,
      'status': ?status,
      'validationData': ?validationData?.toMap(),
      'verificationData': ?verificationData?.toMap(),
      'zoneTag': ?zoneTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      certificateAuthority: pulumi.decodeOptional(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      domainId: pulumi.decodeOptional(map['domainId'], pulumi.decodeString),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectName: pulumi.decodeOptional(
        map['projectName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      validationData: pulumi.decodeNullableObject(
        map['validationData'],
        GetPagesDomainValidationData.fromMap,
      ),
      verificationData: pulumi.decodeNullableObject(
        map['verificationData'],
        GetPagesDomainVerificationData.fromMap,
      ),
      zoneTag: pulumi.decodeOptional(map['zoneTag'], pulumi.decodeString),
    );
  }
}
