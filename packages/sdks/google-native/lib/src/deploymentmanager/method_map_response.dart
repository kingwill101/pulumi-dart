// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment Manager will call these methods during the events of creation/deletion/update/get/setIamPolicy
class const MethodMapResponse({
  /// The action identifier for the create method to be used for this collection
  required final pulumi.Input<String> create,

  /// The action identifier for the delete method to be used for this collection
  required final pulumi.Input<String> delete,

  /// The action identifier for the get method to be used for this collection
  required final pulumi.Input<String> get,

  /// The action identifier for the setIamPolicy method to be used for this collection
  required final pulumi.Input<String> setIamPolicy,

  /// The action identifier for the update method to be used for this collection
  required final pulumi.Input<String> update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'create': create,
      'delete': delete,
      'get': get,
      'setIamPolicy': setIamPolicy,
      'update': update,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      create: pulumi.decodeInput(map['create'], pulumi.decodeString),
      delete: pulumi.decodeInput(map['delete'], pulumi.decodeString),
      get: pulumi.decodeInput(map['get'], pulumi.decodeString),
      setIamPolicy: pulumi.decodeInput(
        map['setIamPolicy'],
        pulumi.decodeString,
      ),
      update: pulumi.decodeInput(map['update'], pulumi.decodeString),
    );
  }
}
