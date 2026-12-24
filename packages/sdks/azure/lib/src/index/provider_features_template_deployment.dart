// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesTemplateDeployment({
  required final pulumi.Input<bool> deleteNestedItemsDuringDeletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteNestedItemsDuringDeletion': deleteNestedItemsDuringDeletion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteNestedItemsDuringDeletion: pulumi.decodeInput(
        map['deleteNestedItemsDuringDeletion'],
        pulumi.decodeBool,
      ),
    );
  }
}
