// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_saspermissions.dart';
import 'get_account_sasresource_types.dart';
import 'get_account_sasservices.dart';

/// {@template pulumi_storage_get_account_sas_get_account_sasargs_doc}
/// Arguments for getAccountSAS.
/// {@endtemplate}
/// {@macro pulumi_storage_get_account_sas_get_account_sasargs_doc}
class const GetAccountSASArgs({
  /// The connection string for the storage account to which this SAS applies. Typically directly from the `primaryConnectionString` attribute of an `azure.storage.Account` resource.
  required final pulumi.Input<String> connectionString,

  /// The expiration time and date of this SAS. Must be a valid ISO-8601 format time/date string.
  ///
  /// &gt; **Note:** The [ISO-8601 Time offset from UTC](https://en.wikipedia.org/wiki/ISO_8601#Time_offsets_from_UTC) is currently not supported by the service, which will result into 409 error.
  required final pulumi.Input<String> expiry,

  /// Only permit `https` access. If `false`, both `http` and `https` are permitted. Defaults to `true`.
  final pulumi.Input<bool?>? httpsOnly,

  /// IP address, or a range of IP addresses, from which to accept requests. When specifying a range, note that the range is inclusive.
  final pulumi.Input<String?>? ipAddresses,

  /// A `permissions` block as defined below.
  final pulumi.Input<GetAccountSASPermissions?>? permissions,

  /// A `resourceTypes` block as defined below.
  required final pulumi.Input<GetAccountSASResourceTypes> resourceTypes,

  /// A `services` block as defined below.
  required final pulumi.Input<GetAccountSASServices> services,

  /// Specifies the signed storage service version to use to authorize requests made with this account SAS. Defaults to `2022-11-02`.
  final pulumi.Input<String?>? signedVersion,

  /// The starting time and date of validity of this SAS. Must be a valid ISO-8601 format time/date string.
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': connectionString,
      'expiry': expiry,
      'httpsOnly': ?httpsOnly,
      'ipAddresses': ?ipAddresses,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            GetAccountSASPermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
      'resourceTypes':
          pulumi.Input.mapInputValue<
            GetAccountSASResourceTypes,
            Map<String, dynamic>
          >(resourceTypes, (value) => value.toMap()),
      'services':
          pulumi.Input.mapInputValue<
            GetAccountSASServices,
            Map<String, dynamic>
          >(services, (value) => value.toMap()),
      'signedVersion': ?signedVersion,
      'start': start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeInput(map['expiry'], pulumi.decodeString),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalObjectInput(
        map['permissions'],
        GetAccountSASPermissions.fromMap,
      ),
      resourceTypes: pulumi.decodeObjectInput(
        map['resourceTypes'],
        GetAccountSASResourceTypes.fromMap,
      ),
      services: pulumi.decodeObjectInput(
        map['services'],
        GetAccountSASServices.fromMap,
      ),
      signedVersion: pulumi.decodeOptionalInput(
        map['signedVersion'],
        pulumi.decodeString,
      ),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}
