// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountSASPermissions({
  /// Should Add permissions be enabled for this SAS?
  final pulumi.Input<bool?>? add,

  /// Should Create permissions be enabled for this SAS?
  final pulumi.Input<bool?>? create,

  /// Should Delete permissions be enabled for this SAS?
  final pulumi.Input<bool?>? delete,

  /// Should Filter by Index Tags permissions be enabled for this SAS?
  final pulumi.Input<bool?>? filter,

  /// Should List permissions be enabled for this SAS?
  final pulumi.Input<bool?>? list,

  /// Should Process permissions be enabled for this SAS?
  final pulumi.Input<bool?>? process,

  /// Should Read permissions be enabled for this SAS?
  final pulumi.Input<bool?>? read,

  /// Should Get / Set Index Tags permissions be enabled for this SAS?
  final pulumi.Input<bool?>? tag,

  /// Should Update permissions be enabled for this SAS?
  final pulumi.Input<bool?>? update,

  /// Should Write permissions be enabled for this SAS?
  ///
  /// &gt; **Note:** Refer to the [SAS creation reference from Azure](https://docs.microsoft.com/rest/api/storageservices/constructing-an-account-sas) for additional details on the fields above.
  final pulumi.Input<bool?>? write,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'add': ?add,
      'create': ?create,
      'delete': ?delete,
      'filter': ?filter,
      'list': ?list,
      'process': ?process,
      'read': ?read,
      'tag': ?tag,
      'update': ?update,
      'write': ?write,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      add: pulumi.decodeOptionalInput(map['add'], pulumi.decodeBool),
      create: pulumi.decodeOptionalInput(map['create'], pulumi.decodeBool),
      delete: pulumi.decodeOptionalInput(map['delete'], pulumi.decodeBool),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeBool),
      list: pulumi.decodeOptionalInput(map['list'], pulumi.decodeBool),
      process: pulumi.decodeOptionalInput(map['process'], pulumi.decodeBool),
      read: pulumi.decodeOptionalInput(map['read'], pulumi.decodeBool),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeBool),
      update: pulumi.decodeOptionalInput(map['update'], pulumi.decodeBool),
      write: pulumi.decodeOptionalInput(map['write'], pulumi.decodeBool),
    );
  }
}
