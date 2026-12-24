// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_server_network.dart';

/// {@template pulumi_index_get_server_get_server_args_doc}
/// Arguments for getServer.
/// {@endtemplate}
/// {@macro pulumi_index_get_server_get_server_args_doc}
class const GetServerArgs({
  /// ID of the server.
  final pulumi.Input<int?>? id,

  /// Name of the server.
  final pulumi.Input<String?>? name,

  /// (map) Private Network the server is attached to.
  final pulumi.Input<List<GetServerNetwork>?>? networks,

  /// (Optional, string) Placement Group ID the server is assigned to.
  final pulumi.Input<int?>? placementGroupId,
  final pulumi.Input<String?>? selector,

  /// Label Selector. For more information about possible values, visit the [Hetzner Cloud Documentation](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final pulumi.Input<String?>? withSelector,

  /// List only servers with the specified status, could contain `initializing`, `starting`, `running`, `stopping`, `off`, `deleting`, `rebuilding`, `migrating`, `unknown`.
  final pulumi.Input<List<String>?>? withStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetServerNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<GetServerNetwork, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'placementGroupId': ?placementGroupId,
      'selector': ?selector,
      'withSelector': ?withSelector,
      'withStatuses': ?withStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(value, GetServerNetwork.fromMap),
      ),
      placementGroupId: pulumi.decodeOptionalInput(
        map['placementGroupId'],
        pulumi.decodeInt,
      ),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
      withStatuses: pulumi.decodeOptionalInput(
        map['withStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
