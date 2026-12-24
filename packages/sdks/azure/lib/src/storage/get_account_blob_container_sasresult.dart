// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_blob_container_saspermissions.dart';

/// Result data returned by getAccountBlobContainerSAS.
class const GetAccountBlobContainerSASResult({
  final String? cacheControl,
  final String? connectionString,
  final String? containerName,
  final String? contentDisposition,
  final String? contentEncoding,
  final String? contentLanguage,
  final String? contentType,
  final String? expiry,
  final bool? httpsOnly,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipAddress,
  final GetAccountBlobContainerSASPermissions? permissions,

  /// The computed Blob Container Shared Access Signature (SAS). The delimiter character ('?') for the query string is the prefix of `sas`.
  final String? sas,
  final String? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheControl': ?cacheControl,
      'connectionString': ?connectionString,
      'containerName': ?containerName,
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLanguage': ?contentLanguage,
      'contentType': ?contentType,
      'expiry': ?expiry,
      'httpsOnly': ?httpsOnly,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'permissions': ?permissions?.toMap(),
      'sas': ?sas,
      'start': ?start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheControl: pulumi.decodeOptional(
        map['cacheControl'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptional(
        map['connectionString'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeOptional(
        map['containerName'],
        pulumi.decodeString,
      ),
      contentDisposition: pulumi.decodeOptional(
        map['contentDisposition'],
        pulumi.decodeString,
      ),
      contentEncoding: pulumi.decodeOptional(
        map['contentEncoding'],
        pulumi.decodeString,
      ),
      contentLanguage: pulumi.decodeOptional(
        map['contentLanguage'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeOptional(map['expiry'], pulumi.decodeString),
      httpsOnly: pulumi.decodeOptional(map['httpsOnly'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      permissions: pulumi.decodeNullableObject(
        map['permissions'],
        GetAccountBlobContainerSASPermissions.fromMap,
      ),
      sas: pulumi.decodeOptional(map['sas'], pulumi.decodeString),
      start: pulumi.decodeOptional(map['start'], pulumi.decodeString),
    );
  }
}
