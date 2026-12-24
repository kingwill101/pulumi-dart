// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppIngressCustomDomain({
  /// The Binding type.
  required final pulumi.Input<String> certificateBindingType,

  /// The ID of the Container App Environment Certificate.
  required final pulumi.Input<String> certificateId,

  /// The name of the Container App.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateBindingType': certificateBindingType,
      'certificateId': certificateId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateBindingType: pulumi.decodeInput(
        map['certificateBindingType'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
