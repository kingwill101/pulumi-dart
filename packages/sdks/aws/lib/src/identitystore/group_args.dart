// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_identitystore_group_group_args_doc}
/// The set of arguments for Group.
/// {@endtemplate}
/// {@macro pulumi_identitystore_group_group_args_doc}
class const GroupArgs({
  /// A string containing the description of the group.
  final pulumi.Input<String?>? description,

  /// A string containing the name of the group. This value is commonly displayed when the group is referenced.
  required final pulumi.Input<String> displayName,

  /// The globally unique identifier for the identity store.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> identityStoreId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'identityStoreId': identityStoreId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      identityStoreId: pulumi.decodeInput(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
