// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_role_definition_privilege.dart';

/// {@template pulumi_cosmosdb_mongo_role_definition_mongo_role_definition_args_doc}
/// The set of arguments for MongoRoleDefinition.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_mongo_role_definition_mongo_role_definition_args_doc}
class const MongoRoleDefinitionArgs({
  /// The resource ID of the Mongo DB. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cosmosMongoDatabaseId,

  /// A list of Mongo Roles which are inherited to the Mongo Role Definition.
  ///
  /// &gt; **Note:** The role that needs to be inherited should exist in the Mongo DB of `cosmosMongoDatabaseId`.
  final pulumi.Input<List<String>?>? inheritedRoleNames,

  /// A `privilege` block as defined below.
  final pulumi.Input<List<MongoRoleDefinitionPrivilege>?>? privileges,

  /// The user-friendly name for the Mongo Role Definition. It must be unique for the database account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosMongoDatabaseId': cosmosMongoDatabaseId,
      'inheritedRoleNames': ?inheritedRoleNames,
      'privileges':
          ?pulumi.Input.mapOptionalInputValue<
            List<MongoRoleDefinitionPrivilege>,
            List<Map<String, dynamic>>
          >(
            privileges,
            (value) =>
                pulumi.Input.encodeList<
                  MongoRoleDefinitionPrivilege,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roleName': roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosMongoDatabaseId: pulumi.decodeInput(
        map['cosmosMongoDatabaseId'],
        pulumi.decodeString,
      ),
      inheritedRoleNames: pulumi.decodeOptionalInput(
        map['inheritedRoleNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privileges: pulumi.decodeOptionalInput(
        map['privileges'],
        (value) => pulumi.decodeObjectList(
          value,
          MongoRoleDefinitionPrivilege.fromMap,
        ),
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
