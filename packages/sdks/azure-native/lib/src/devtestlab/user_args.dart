// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_identity.dart';
import 'user_secret_store.dart';

/// {@template pulumi_devtestlab_user_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_user_args_doc}
class const UserArgs({
  /// The identity of the user.
  final pulumi.Input<UserIdentity?>? identity,

  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the user profile.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The secret store of the user.
  final pulumi.Input<UserSecretStore?>? secretStore,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            UserIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'labName': labName,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            UserSecretStore,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        UserIdentity.fromMap,
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        UserSecretStore.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
