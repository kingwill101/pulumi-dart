// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage Account.
class const StorageAccountResponse({
  /// The container in the storage account, only to be specified for WASB storage accounts.
  final pulumi.Input<String?>? container,

  /// Enable secure channel or not, it's an optional field. Default value is false when cluster version &lt; 5.1 and true when cluster version &gt;= 5.1 ,
  final pulumi.Input<bool?>? enableSecureChannel,

  /// The filesystem, only to be specified for Azure Data Lake Storage Gen 2.
  final pulumi.Input<String?>? fileSystem,

  /// The file share name.
  final pulumi.Input<String?>? fileshare,

  /// Whether or not the storage account is the default storage account.
  final pulumi.Input<bool?>? isDefault,

  /// The storage account access key.
  final pulumi.Input<String?>? key,

  /// The managed identity (MSI) that is allowed to access the storage account, only to be specified for Azure Data Lake Storage Gen 2.
  final pulumi.Input<String?>? msiResourceId,

  /// The name of the storage account.
  final pulumi.Input<String?>? name,

  /// The resource ID of storage account, only to be specified for Azure Data Lake Storage Gen 2.
  final pulumi.Input<String?>? resourceId,

  /// The shared access signature key.
  final pulumi.Input<String?>? saskey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': ?container,
      'enableSecureChannel': ?enableSecureChannel,
      'fileSystem': ?fileSystem,
      'fileshare': ?fileshare,
      'isDefault': ?isDefault,
      'key': ?key,
      'msiResourceId': ?msiResourceId,
      'name': ?name,
      'resourceId': ?resourceId,
      'saskey': ?saskey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeOptionalInput(
        map['container'],
        pulumi.decodeString,
      ),
      enableSecureChannel: pulumi.decodeOptionalInput(
        map['enableSecureChannel'],
        pulumi.decodeBool,
      ),
      fileSystem: pulumi.decodeOptionalInput(
        map['fileSystem'],
        pulumi.decodeString,
      ),
      fileshare: pulumi.decodeOptionalInput(
        map['fileshare'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      msiResourceId: pulumi.decodeOptionalInput(
        map['msiResourceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      saskey: pulumi.decodeOptionalInput(map['saskey'], pulumi.decodeString),
    );
  }
}
