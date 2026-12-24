// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_identity.dart';
import 'account_storage.dart';

/// {@template pulumi_videoindexer_account_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_videoindexer_account_account_args_doc}
class const AccountArgs({
  /// An `identity` block as defined below.
  required final pulumi.Input<AccountIdentity> identity,

  /// The Azure location where the Video Indexer Account exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Video Indexer Account. Changing the name forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The public network access for the Video Indexer Account. Possible values are `Enabled` and `Disabled`. Defaults to `Enabled`.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The name of the Resource Group that the Video Indexer Account will be associated with. Changing the name forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `storage` block as defined below.
  required final pulumi.Input<AccountStorage> storage,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          pulumi.Input.mapInputValue<AccountIdentity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'name': ?name,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'storage':
          pulumi.Input.mapInputValue<AccountStorage, Map<String, dynamic>>(
            storage,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AccountIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storage: pulumi.decodeObjectInput(map['storage'], AccountStorage.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
