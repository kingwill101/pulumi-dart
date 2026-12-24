// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_blob_container_saspermissions.dart';

/// {@template pulumi_storage_get_account_blob_container_sas_get_account_blob_container_sasargs_doc}
/// Arguments for getAccountBlobContainerSAS.
/// {@endtemplate}
/// {@macro pulumi_storage_get_account_blob_container_sas_get_account_blob_container_sasargs_doc}
class const GetAccountBlobContainerSASArgs({
  /// The `Cache-Control` response header that is sent when this SAS token is used.
  final pulumi.Input<String?>? cacheControl,

  /// The connection string for the storage account to which this SAS applies. Typically directly from the `primaryConnectionString` attribute of an `azure.storage.Account` resource.
  required final pulumi.Input<String> connectionString,

  /// Name of the container.
  required final pulumi.Input<String> containerName,

  /// The `Content-Disposition` response header that is sent when this SAS token is used.
  final pulumi.Input<String?>? contentDisposition,

  /// The `Content-Encoding` response header that is sent when this SAS token is used.
  final pulumi.Input<String?>? contentEncoding,

  /// The `Content-Language` response header that is sent when this SAS token is used.
  final pulumi.Input<String?>? contentLanguage,

  /// The `Content-Type` response header that is sent when this SAS token is used.
  final pulumi.Input<String?>? contentType,

  /// The expiration time and date of this SAS. Must be a valid ISO-8601 format time/date string.
  ///
  /// &gt; **Note:** The [ISO-8601 Time offset from UTC](https://en.wikipedia.org/wiki/ISO_8601#Time_offsets_from_UTC) is currently not supported by the service, which will result into 409 error.
  required final pulumi.Input<String> expiry,

  /// Only permit `https` access. If `false`, both `http` and `https` are permitted. Defaults to `true`.
  final pulumi.Input<bool?>? httpsOnly,

  /// Single IPv4 address or range (connected with a dash) of IPv4 addresses.
  final pulumi.Input<String?>? ipAddress,

  /// Should Permissions permissions be enabled for this SAS?
  final pulumi.Input<GetAccountBlobContainerSASPermissions?>? permissions,

  /// The starting time and date of validity of this SAS. Must be a valid ISO-8601 format time/date string.
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheControl': ?cacheControl,
      'connectionString': connectionString,
      'containerName': containerName,
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLanguage': ?contentLanguage,
      'contentType': ?contentType,
      'expiry': expiry,
      'httpsOnly': ?httpsOnly,
      'ipAddress': ?ipAddress,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            GetAccountBlobContainerSASPermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
      'start': start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheControl: pulumi.decodeOptionalInput(
        map['cacheControl'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      contentDisposition: pulumi.decodeOptionalInput(
        map['contentDisposition'],
        pulumi.decodeString,
      ),
      contentEncoding: pulumi.decodeOptionalInput(
        map['contentEncoding'],
        pulumi.decodeString,
      ),
      contentLanguage: pulumi.decodeOptionalInput(
        map['contentLanguage'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeInput(map['expiry'], pulumi.decodeString),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalObjectInput(
        map['permissions'],
        GetAccountBlobContainerSASPermissions.fromMap,
      ),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}
