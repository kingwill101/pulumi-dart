// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customproviders_association_args_doc}
/// The set of arguments for Association.
/// {@endtemplate}
/// {@macro pulumi_customproviders_association_args_doc}
class const AssociationArgs({
  /// The name of the association.
  final pulumi.Input<String?>? associationName,

  /// The scope of the association. The scope can be any valid REST resource instance. For example, use '/subscriptions/{subscription-id}/resourceGroups/{resource-group-name}/providers/Microsoft.Compute/virtualMachines/{vm-name}' for a virtual machine resource.
  required final pulumi.Input<String> scope,

  /// The REST resource instance of the target resource for this association.
  final pulumi.Input<String?>? targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationName': ?associationName,
      'scope': scope,
      'targetResourceId': ?targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationName: pulumi.decodeOptionalInput(
        map['associationName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      targetResourceId: pulumi.decodeOptionalInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
