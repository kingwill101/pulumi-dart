// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_identity.dart';
import 'account_storage.dart';

/// Input properties used for looking up and filtering Account resources.
class const AccountState({
  /// An `identity` block as defined below.
  final pulumi.Input<AccountIdentity?>? identity,

  /// The Azure location where the Video Indexer Account exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Video Indexer Account. Changing the name forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The public network access for the Video Indexer Account. Possible values are `Enabled` and `Disabled`. Defaults to `Enabled`.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The name of the Resource Group that the Video Indexer Account will be associated with. Changing the name forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `storage` block as defined below.
  final pulumi.Input<AccountStorage?>? storage,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AccountIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': ?resourceGroupName,
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            AccountStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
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
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        AccountStorage.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
