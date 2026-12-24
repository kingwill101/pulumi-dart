// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bundle_compute_type.dart';
import 'get_bundle_root_storage.dart';
import 'get_bundle_user_storage.dart';

/// Result data returned by getBundle.
class const GetBundleResult({
  final String? bundleId,

  /// Compute type. See supported fields below.
  final List<GetBundleComputeType>? computeTypes,

  /// Description of the bundle.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the compute type.
  final String? name,
  final String? owner,
  final String? region,

  /// Root volume. See supported fields below.
  final List<GetBundleRootStorage>? rootStorages,

  /// User storage. See supported fields below.
  final List<GetBundleUserStorage>? userStorages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleId': ?bundleId,
      'computeTypes': ?switch (computeTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBundleComputeType, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'owner': ?owner,
      'region': ?region,
      'rootStorages': ?switch (rootStorages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBundleRootStorage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'userStorages': ?switch (userStorages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBundleUserStorage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleId: pulumi.decodeOptional(map['bundleId'], pulumi.decodeString),
      computeTypes: pulumi.decodeOptional(
        map['computeTypes'],
        (value) => pulumi.decodeObjectList(value, GetBundleComputeType.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rootStorages: pulumi.decodeOptional(
        map['rootStorages'],
        (value) => pulumi.decodeObjectList(value, GetBundleRootStorage.fromMap),
      ),
      userStorages: pulumi.decodeOptional(
        map['userStorages'],
        (value) => pulumi.decodeObjectList(value, GetBundleUserStorage.fromMap),
      ),
    );
  }
}
