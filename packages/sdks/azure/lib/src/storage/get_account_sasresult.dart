// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_saspermissions.dart';
import 'get_account_sasresource_types.dart';
import 'get_account_sasservices.dart';

/// Result data returned by getAccountSAS.
class const GetAccountSASResult({
  final String? connectionString,
  final String? expiry,
  final bool? httpsOnly,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipAddresses,
  final GetAccountSASPermissions? permissions,
  final GetAccountSASResourceTypes? resourceTypes,

  /// The computed Account Shared Access Signature (SAS).
  final String? sas,
  final GetAccountSASServices? services,
  final String? signedVersion,
  final String? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'expiry': ?expiry,
      'httpsOnly': ?httpsOnly,
      'id': ?id,
      'ipAddresses': ?ipAddresses,
      'permissions': ?permissions?.toMap(),
      'resourceTypes': ?resourceTypes?.toMap(),
      'sas': ?sas,
      'services': ?services?.toMap(),
      'signedVersion': ?signedVersion,
      'start': ?start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptional(
        map['connectionString'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeOptional(map['expiry'], pulumi.decodeString),
      httpsOnly: pulumi.decodeOptional(map['httpsOnly'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddresses: pulumi.decodeOptional(
        map['ipAddresses'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeNullableObject(
        map['permissions'],
        GetAccountSASPermissions.fromMap,
      ),
      resourceTypes: pulumi.decodeNullableObject(
        map['resourceTypes'],
        GetAccountSASResourceTypes.fromMap,
      ),
      sas: pulumi.decodeOptional(map['sas'], pulumi.decodeString),
      services: pulumi.decodeNullableObject(
        map['services'],
        GetAccountSASServices.fromMap,
      ),
      signedVersion: pulumi.decodeOptional(
        map['signedVersion'],
        pulumi.decodeString,
      ),
      start: pulumi.decodeOptional(map['start'], pulumi.decodeString),
    );
  }
}
