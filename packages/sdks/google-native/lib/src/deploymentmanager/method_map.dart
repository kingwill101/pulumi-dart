// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment Manager will call these methods during the events of creation/deletion/update/get/setIamPolicy
class const MethodMap({
  /// The action identifier for the create method to be used for this collection
  final pulumi.Input<String?>? create,

  /// The action identifier for the delete method to be used for this collection
  final pulumi.Input<String?>? delete,

  /// The action identifier for the get method to be used for this collection
  final pulumi.Input<String?>? get,

  /// The action identifier for the setIamPolicy method to be used for this collection
  final pulumi.Input<String?>? setIamPolicy,

  /// The action identifier for the update method to be used for this collection
  final pulumi.Input<String?>? update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'create': ?create,
      'delete': ?delete,
      'get': ?get,
      'setIamPolicy': ?setIamPolicy,
      'update': ?update,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      create: pulumi.decodeOptionalInput(map['create'], pulumi.decodeString),
      delete: pulumi.decodeOptionalInput(map['delete'], pulumi.decodeString),
      get: pulumi.decodeOptionalInput(map['get'], pulumi.decodeString),
      setIamPolicy: pulumi.decodeOptionalInput(
        map['setIamPolicy'],
        pulumi.decodeString,
      ),
      update: pulumi.decodeOptionalInput(map['update'], pulumi.decodeString),
    );
  }
}
