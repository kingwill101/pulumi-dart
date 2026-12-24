// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountBlobContainerSASPermissions({
  /// Should Add permissions be enabled for this SAS?
  final pulumi.Input<bool?>? add,

  /// Should Create permissions be enabled for this SAS?
  final pulumi.Input<bool?>? create,

  /// Should Delete permissions be enabled for this SAS?
  final pulumi.Input<bool?>? delete,

  /// Should Delete version permissions be enabled for this SAS?
  final pulumi.Input<bool?>? deleteVersion,

  /// Should Execute permissions be enabled for this SAS?
  final pulumi.Input<bool?>? execute,

  /// Should Find permissions be enabled for this SAS?
  final pulumi.Input<bool?>? find,

  /// Should List permissions be enabled for this SAS?
  final pulumi.Input<bool?>? list,

  /// Should Move permissions be enabled for this SAS?
  final pulumi.Input<bool?>? move,

  /// Should Ownership permissions be enabled for this SAS?
  final pulumi.Input<bool?>? ownership,

  /// Should Permissions permissions be enabled for this SAS?
  final pulumi.Input<bool?>? permissions,

  /// Should Read permissions be enabled for this SAS?
  final pulumi.Input<bool?>? read,

  /// Should Set Immutability Policy permissions be enabled for this SAS?
  final pulumi.Input<bool?>? setImmutabilityPolicy,

  /// Should Tags permissions be enabled for this SAS?
  final pulumi.Input<bool?>? tags,

  /// Should Write permissions be enabled for this SAS?
  ///
  /// &gt; **Note:** Refer to the [SAS creation reference from Azure](https://docs.microsoft.com/rest/api/storageservices/create-service-sas) for additional details on the fields above.
  final pulumi.Input<bool?>? write,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'add': ?add,
      'create': ?create,
      'delete': ?delete,
      'deleteVersion': ?deleteVersion,
      'execute': ?execute,
      'find': ?find,
      'list': ?list,
      'move': ?move,
      'ownership': ?ownership,
      'permissions': ?permissions,
      'read': ?read,
      'setImmutabilityPolicy': ?setImmutabilityPolicy,
      'tags': ?tags,
      'write': ?write,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      add: pulumi.decodeOptionalInput(map['add'], pulumi.decodeBool),
      create: pulumi.decodeOptionalInput(map['create'], pulumi.decodeBool),
      delete: pulumi.decodeOptionalInput(map['delete'], pulumi.decodeBool),
      deleteVersion: pulumi.decodeOptionalInput(
        map['deleteVersion'],
        pulumi.decodeBool,
      ),
      execute: pulumi.decodeOptionalInput(map['execute'], pulumi.decodeBool),
      find: pulumi.decodeOptionalInput(map['find'], pulumi.decodeBool),
      list: pulumi.decodeOptionalInput(map['list'], pulumi.decodeBool),
      move: pulumi.decodeOptionalInput(map['move'], pulumi.decodeBool),
      ownership: pulumi.decodeOptionalInput(
        map['ownership'],
        pulumi.decodeBool,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        pulumi.decodeBool,
      ),
      read: pulumi.decodeOptionalInput(map['read'], pulumi.decodeBool),
      setImmutabilityPolicy: pulumi.decodeOptionalInput(
        map['setImmutabilityPolicy'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(map['tags'], pulumi.decodeBool),
      write: pulumi.decodeOptionalInput(map['write'], pulumi.decodeBool),
    );
  }
}
