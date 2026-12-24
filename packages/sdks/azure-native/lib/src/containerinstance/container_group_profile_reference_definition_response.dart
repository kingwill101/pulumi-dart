// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The container group profile reference.
class const ContainerGroupProfileReferenceDefinitionResponse({
  /// The container group profile reference id.This will be an ARM resource id in the form: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.ContainerInstance/containerGroupProfiles/{containerGroupProfileName}'.
  final pulumi.Input<String?>? id,

  /// The container group profile reference revision.
  final pulumi.Input<int?>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'revision': ?revision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
    );
  }
}
