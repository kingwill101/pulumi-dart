// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_mover_job_definition_mover_job_definition_args_doc}
/// The set of arguments for MoverJobDefinition.
/// {@endtemplate}
/// {@macro pulumi_storage_mover_job_definition_mover_job_definition_args_doc}
class const MoverJobDefinitionArgs({
  /// Specifies the name of the Storage Mover Agent to assign for new Job Runs of this Storage Mover Job Definition.
  final pulumi.Input<String?>? agentName,

  /// Specifies the strategy to use for copy. Possible values are `Additive` and `Mirror`.
  required final pulumi.Input<String> copyMode,

  /// Specifies a description for this Storage Mover Job Definition.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Storage Mover Job Definition. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Storage Mover Source Endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceName,

  /// Specifies the sub path to use when reading from the Storage Mover Source Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceSubPath,

  /// Specifies the ID of the Storage Mover Project. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageMoverProjectId,

  /// Specifies the name of the Storage Mover target Endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetName,

  /// Specifies the sub path to use when writing to the Storage Mover Target Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? targetSubPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': ?agentName,
      'copyMode': copyMode,
      'description': ?description,
      'name': ?name,
      'sourceName': sourceName,
      'sourceSubPath': ?sourceSubPath,
      'storageMoverProjectId': storageMoverProjectId,
      'targetName': targetName,
      'targetSubPath': ?targetSubPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeOptionalInput(
        map['agentName'],
        pulumi.decodeString,
      ),
      copyMode: pulumi.decodeInput(map['copyMode'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
      sourceSubPath: pulumi.decodeOptionalInput(
        map['sourceSubPath'],
        pulumi.decodeString,
      ),
      storageMoverProjectId: pulumi.decodeInput(
        map['storageMoverProjectId'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
      targetSubPath: pulumi.decodeOptionalInput(
        map['targetSubPath'],
        pulumi.decodeString,
      ),
    );
  }
}
