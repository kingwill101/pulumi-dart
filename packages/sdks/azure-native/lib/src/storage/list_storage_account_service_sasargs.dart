// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_protocol.dart';

/// {@template pulumi_storage_list_storage_account_service_sasargs_doc}
/// Arguments for listStorageAccountServiceSAS.
/// {@endtemplate}
/// {@macro pulumi_storage_list_storage_account_service_sasargs_doc}
class const ListStorageAccountServiceSASArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The response header override for cache control.
  final pulumi.Input<String?>? cacheControl,

  /// The canonical path to the signed resource.
  required final pulumi.Input<String> canonicalizedResource,

  /// The response header override for content disposition.
  final pulumi.Input<String?>? contentDisposition,

  /// The response header override for content encoding.
  final pulumi.Input<String?>? contentEncoding,

  /// The response header override for content language.
  final pulumi.Input<String?>? contentLanguage,

  /// The response header override for content type.
  final pulumi.Input<String?>? contentType,

  /// An IP address or a range of IP addresses from which to accept requests.
  final pulumi.Input<String?>? iPAddressOrRange,

  /// A unique value up to 64 characters in length that correlates to an access policy specified for the container, queue, or table.
  final pulumi.Input<String?>? identifier,

  /// The key to sign the account SAS token with.
  final pulumi.Input<String?>? keyToSign,

  /// The end of partition key.
  final pulumi.Input<String?>? partitionKeyEnd,

  /// The start of partition key.
  final pulumi.Input<String?>? partitionKeyStart,

  /// The signed permissions for the service SAS. Possible values include: Read (r), Write (w), Delete (d), List (l), Add (a), Create (c), Update (u) and Process (p).
  final pulumi.Input<dynamic>? permissions,

  /// The protocol permitted for a request made with the account SAS.
  final pulumi.Input<HttpProtocol?>? protocols,

  /// The signed services accessible with the service SAS. Possible values include: Blob (b), Container (c), File (f), Share (s).
  final pulumi.Input<dynamic>? resource,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The end of row key.
  final pulumi.Input<String?>? rowKeyEnd,

  /// The start of row key.
  final pulumi.Input<String?>? rowKeyStart,

  /// The time at which the shared access signature becomes invalid.
  final pulumi.Input<String?>? sharedAccessExpiryTime,

  /// The time at which the SAS becomes valid.
  final pulumi.Input<String?>? sharedAccessStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'cacheControl': ?cacheControl,
      'canonicalizedResource': canonicalizedResource,
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLanguage': ?contentLanguage,
      'contentType': ?contentType,
      'iPAddressOrRange': ?iPAddressOrRange,
      'identifier': ?identifier,
      'keyToSign': ?keyToSign,
      'partitionKeyEnd': ?partitionKeyEnd,
      'partitionKeyStart': ?partitionKeyStart,
      'permissions': ?permissions,
      'protocols': ?pulumi.Input.mapOptionalInputValue<HttpProtocol, String>(
        protocols,
        (value) => value.wireValue,
      ),
      'resource': ?resource,
      'resourceGroupName': resourceGroupName,
      'rowKeyEnd': ?rowKeyEnd,
      'rowKeyStart': ?rowKeyStart,
      'sharedAccessExpiryTime': ?sharedAccessExpiryTime,
      'sharedAccessStartTime': ?sharedAccessStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      cacheControl: pulumi.decodeOptionalInput(
        map['cacheControl'],
        pulumi.decodeString,
      ),
      canonicalizedResource: pulumi.decodeInput(
        map['canonicalizedResource'],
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
      iPAddressOrRange: pulumi.decodeOptionalInput(
        map['iPAddressOrRange'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      keyToSign: pulumi.decodeOptionalInput(
        map['keyToSign'],
        pulumi.decodeString,
      ),
      partitionKeyEnd: pulumi.decodeOptionalInput(
        map['partitionKeyEnd'],
        pulumi.decodeString,
      ),
      partitionKeyStart: pulumi.decodeOptionalInput(
        map['partitionKeyStart'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => value,
      ),
      protocols: pulumi.decodeEnumOptionalInput(
        map['protocols'],
        HttpProtocol.fromValue,
      ),
      resource: pulumi.decodeOptionalInput(map['resource'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rowKeyEnd: pulumi.decodeOptionalInput(
        map['rowKeyEnd'],
        pulumi.decodeString,
      ),
      rowKeyStart: pulumi.decodeOptionalInput(
        map['rowKeyStart'],
        pulumi.decodeString,
      ),
      sharedAccessExpiryTime: pulumi.decodeOptionalInput(
        map['sharedAccessExpiryTime'],
        pulumi.decodeString,
      ),
      sharedAccessStartTime: pulumi.decodeOptionalInput(
        map['sharedAccessStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
