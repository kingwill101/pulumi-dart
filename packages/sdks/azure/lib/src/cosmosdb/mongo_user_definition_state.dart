// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MongoUserDefinition resources.
class const MongoUserDefinitionState({
  /// The resource ID of the Mongo DB. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? cosmosMongoDatabaseId,

  /// A list of Mongo Roles that are inherited to the Mongo User Definition.
  ///
  /// &gt; **Note:** The role that needs to be inherited should exist in the Mongo DB of `cosmosMongoDatabaseId`.
  final pulumi.Input<List<String>?>? inheritedRoleNames,

  /// The password for the Mongo User Definition.
  final pulumi.Input<String?>? password,

  /// The username for the Mongo User Definition. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosMongoDatabaseId': ?cosmosMongoDatabaseId,
      'inheritedRoleNames': ?inheritedRoleNames,
      'password': ?password,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosMongoDatabaseId: pulumi.decodeOptionalInput(
        map['cosmosMongoDatabaseId'],
        pulumi.decodeString,
      ),
      inheritedRoleNames: pulumi.decodeOptionalInput(
        map['inheritedRoleNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
