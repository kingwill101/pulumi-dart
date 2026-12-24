// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_mongo_user_definition_mongo_user_definition_args_doc}
/// The set of arguments for MongoUserDefinition.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_mongo_user_definition_mongo_user_definition_args_doc}
class const MongoUserDefinitionArgs({
  /// The resource ID of the Mongo DB. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cosmosMongoDatabaseId,

  /// A list of Mongo Roles that are inherited to the Mongo User Definition.
  ///
  /// &gt; **Note:** The role that needs to be inherited should exist in the Mongo DB of `cosmosMongoDatabaseId`.
  final pulumi.Input<List<String>?>? inheritedRoleNames,

  /// The password for the Mongo User Definition.
  required final pulumi.Input<String> password,

  /// The username for the Mongo User Definition. Changing this forces a new resource to be created.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosMongoDatabaseId': cosmosMongoDatabaseId,
      'inheritedRoleNames': ?inheritedRoleNames,
      'password': password,
      'username': username,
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
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
