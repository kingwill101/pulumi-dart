// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_get_persistent_resource_args_doc}
/// Arguments for getPersistentResource.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_get_persistent_resource_args_doc}
class const GetPersistentResourceArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> persistentResourceId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'persistentResourceId': persistentResourceId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      persistentResourceId: pulumi.decodeInput(
        map['persistentResourceId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
