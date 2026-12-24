// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_mover_project_mover_project_args_doc}
/// The set of arguments for MoverProject.
/// {@endtemplate}
/// {@macro pulumi_storage_mover_project_mover_project_args_doc}
class const MoverProjectArgs({
  /// Specifies a description for this Storage Mover Project.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Storage Mover Project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the storage mover for this Storage Mover Project. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageMoverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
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
      storageMoverId: pulumi.decodeInput(
        map['storageMoverId'],
        pulumi.decodeString,
      ),
    );
  }
}
