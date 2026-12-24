// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_mover_target_endpoint_mover_target_endpoint_args_doc}
/// The set of arguments for MoverTargetEndpoint.
/// {@endtemplate}
/// {@macro pulumi_storage_mover_target_endpoint_mover_target_endpoint_args_doc}
class const MoverTargetEndpointArgs({
  /// Specifies a description for the Storage Mover Target Endpoint.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Storage Mover Target Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the storage account for this Storage Mover Target Endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,

  /// Specifies the name of the storage blob container for this Storage Mover Target Endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageContainerName,

  /// Specifies the ID of the storage mover for this Storage Mover Target Endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageMoverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'storageAccountId': storageAccountId,
      'storageContainerName': storageContainerName,
      'storageMoverId': storageMoverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
      storageMoverId: pulumi.decodeInput(
        map['storageMoverId'],
        pulumi.decodeString,
      ),
    );
  }
}
