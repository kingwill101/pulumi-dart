// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_mover_source_endpoint_mover_source_endpoint_args_doc}
/// The set of arguments for MoverSourceEndpoint.
/// {@endtemplate}
/// {@macro pulumi_storage_mover_source_endpoint_mover_source_endpoint_args_doc}
class const MoverSourceEndpointArgs({
  /// Specifies a description for the Storage Mover Source Endpoint.
  final pulumi.Input<String?>? description,

  /// Specifies the directory being exported from the server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? export,

  /// Specifies the host name or IP address of the server exporting the file system. Changing this forces a new resource to be created.
  required final pulumi.Input<String> host,

  /// Specifies the name which should be used for this Storage Mover Source Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the NFS protocol version. Possible values are `NFSauto`, `NFSv3` and `NFSv4`. Defaults to `NFSauto`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? nfsVersion,

  /// Specifies the ID of the Storage Mover for this Storage Mover Source Endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageMoverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'export': ?export,
      'host': host,
      'name': ?name,
      'nfsVersion': ?nfsVersion,
      'storageMoverId': storageMoverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      export: pulumi.decodeOptionalInput(map['export'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nfsVersion: pulumi.decodeOptionalInput(
        map['nfsVersion'],
        pulumi.decodeString,
      ),
      storageMoverId: pulumi.decodeInput(
        map['storageMoverId'],
        pulumi.decodeString,
      ),
    );
  }
}
