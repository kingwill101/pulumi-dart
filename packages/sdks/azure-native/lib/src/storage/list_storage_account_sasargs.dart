// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_protocol.dart';

/// {@template pulumi_storage_list_storage_account_sasargs_doc}
/// Arguments for listStorageAccountSAS.
/// {@endtemplate}
/// {@macro pulumi_storage_list_storage_account_sasargs_doc}
class const ListStorageAccountSASArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// An IP address or a range of IP addresses from which to accept requests.
  final pulumi.Input<String?>? iPAddressOrRange,

  /// The key to sign the account SAS token with.
  final pulumi.Input<String?>? keyToSign,

  /// The signed permissions for the account SAS. Possible values include: Read (r), Write (w), Delete (d), List (l), Add (a), Create (c), Update (u) and Process (p).
  required final pulumi.Input<dynamic> permissions,

  /// The protocol permitted for a request made with the account SAS.
  final pulumi.Input<HttpProtocol?>? protocols,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The signed resource types that are accessible with the account SAS. Service (s): Access to service-level APIs; Container (c): Access to container-level APIs; Object (o): Access to object-level APIs for blobs, queue messages, table entities, and files.
  required final pulumi.Input<dynamic> resourceTypes,

  /// The signed services accessible with the account SAS. Possible values include: Blob (b), Queue (q), Table (t), File (f).
  required final pulumi.Input<dynamic> services,

  /// The time at which the shared access signature becomes invalid.
  required final pulumi.Input<String> sharedAccessExpiryTime,

  /// The time at which the SAS becomes valid.
  final pulumi.Input<String?>? sharedAccessStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'iPAddressOrRange': ?iPAddressOrRange,
      'keyToSign': ?keyToSign,
      'permissions': permissions,
      'protocols': ?pulumi.Input.mapOptionalInputValue<HttpProtocol, String>(
        protocols,
        (value) => value.wireValue,
      ),
      'resourceGroupName': resourceGroupName,
      'resourceTypes': resourceTypes,
      'services': services,
      'sharedAccessExpiryTime': sharedAccessExpiryTime,
      'sharedAccessStartTime': ?sharedAccessStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      iPAddressOrRange: pulumi.decodeOptionalInput(
        map['iPAddressOrRange'],
        pulumi.decodeString,
      ),
      keyToSign: pulumi.decodeOptionalInput(
        map['keyToSign'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeInput(map['permissions'], (value) => value),
      protocols: pulumi.decodeEnumOptionalInput(
        map['protocols'],
        HttpProtocol.fromValue,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeInput(map['resourceTypes'], (value) => value),
      services: pulumi.decodeInput(map['services'], (value) => value),
      sharedAccessExpiryTime: pulumi.decodeInput(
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
