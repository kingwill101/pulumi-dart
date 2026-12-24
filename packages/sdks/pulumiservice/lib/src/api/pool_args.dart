// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_agents_pool_args_doc}
/// The set of arguments for Pool.
/// {@endtemplate}
/// {@macro pulumi_api_agents_pool_args_doc}
class const PoolArgs({
  /// The description
  required final pulumi.Input<String> description,

  /// The name
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The agent pool identifier
  final pulumi.Input<String?>? poolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'name': name,
      'orgName': orgName,
      'poolId': ?poolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      poolId: pulumi.decodeOptionalInput(map['poolId'], pulumi.decodeString),
    );
  }
}
