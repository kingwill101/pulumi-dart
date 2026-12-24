// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_acl.dart';

/// {@template pulumi_storage_get_share_get_share_args_doc}
/// Arguments for getShare.
/// {@endtemplate}
/// {@macro pulumi_storage_get_share_get_share_args_doc}
class const GetShareArgs({
  /// One or more acl blocks as defined below.
  final pulumi.Input<List<GetShareAcl>?>? acls,

  /// A map of custom file share metadata.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name of the share.
  required final pulumi.Input<String> name,

  /// The ID of the storage account in which the share exists.
  ///
  /// &gt; **Note:** One of `storageAccountName` or `storageAccountId` must be specified. When specifying `storageAccountId` the resource will use the Resource Manager API, rather than the Data Plane API.
  final pulumi.Input<String?>? storageAccountId,

  /// The name of the storage account in which the share exists. This property is deprecated in favour of `storageAccountId`.
  final pulumi.Input<String?>? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acls':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetShareAcl>,
            List<Map<String, dynamic>>
          >(
            acls,
            (value) =>
                pulumi.Input.encodeList<GetShareAcl, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'metadata': ?metadata,
      'name': name,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acls: pulumi.decodeOptionalInput(
        map['acls'],
        (value) => pulumi.decodeObjectList(value, GetShareAcl.fromMap),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
