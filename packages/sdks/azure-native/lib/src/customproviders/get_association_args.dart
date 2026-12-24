// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customproviders_get_association_args_doc}
/// Arguments for getAssociation.
/// {@endtemplate}
/// {@macro pulumi_customproviders_get_association_args_doc}
class const GetAssociationArgs({
  /// The name of the association.
  required final pulumi.Input<String> associationName,

  /// The scope of the association.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationName': associationName,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationName: pulumi.decodeInput(
        map['associationName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
