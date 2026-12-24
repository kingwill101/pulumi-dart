// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_client.dart';
import 'nfs_share_storage_type.dart';

/// {@template pulumi_baremetalsolution_v2_nfs_share_args_doc}
/// The set of arguments for NfsShare.
/// {@endtemplate}
/// {@macro pulumi_baremetalsolution_v2_nfs_share_args_doc}
class const NfsShareArgs({
  /// List of allowed access points.
  final pulumi.Input<List<AllowedClient>?>? allowedClients,

  /// Labels as key value pairs.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Immutable. The name of the NFS share.
  final pulumi.Input<String?>? name,

  /// Immutable. Pod name. Pod is an independent part of infrastructure. NFSShare can only be connected to the assets (networks, instances) allocated in the same pod.
  final pulumi.Input<String?>? pod,
  final pulumi.Input<String?>? project,

  /// The requested size, in GiB.
  final pulumi.Input<String?>? requestedSizeGib,

  /// Immutable. The storage type of the underlying volume.
  final pulumi.Input<NfsShareStorageType?>? storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClients':
          ?pulumi.Input.mapOptionalInputValue<
            List<AllowedClient>,
            List<Map<String, dynamic>>
          >(
            allowedClients,
            (value) =>
                pulumi.Input.encodeList<AllowedClient, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'pod': ?pod,
      'project': ?project,
      'requestedSizeGib': ?requestedSizeGib,
      'storageType':
          ?pulumi.Input.mapOptionalInputValue<NfsShareStorageType, String>(
            storageType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedClients: pulumi.decodeOptionalInput(
        map['allowedClients'],
        (value) => pulumi.decodeObjectList(value, AllowedClient.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pod: pulumi.decodeOptionalInput(map['pod'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestedSizeGib: pulumi.decodeOptionalInput(
        map['requestedSizeGib'],
        pulumi.decodeString,
      ),
      storageType: pulumi.decodeEnumOptionalInput(
        map['storageType'],
        NfsShareStorageType.fromValue,
      ),
    );
  }
}
