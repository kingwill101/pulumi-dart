// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MoverProject resources.
class const MoverProjectState({
  /// Specifies a description for this Storage Mover Project.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Storage Mover Project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the storage mover for this Storage Mover Project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageMoverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'storageMoverId': ?storageMoverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageMoverId: pulumi.decodeOptionalInput(
        map['storageMoverId'],
        pulumi.decodeString,
      ),
    );
  }
}
