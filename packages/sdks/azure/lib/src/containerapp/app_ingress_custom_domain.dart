// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppIngressCustomDomain({
  /// The Binding type.
  final pulumi.Input<String?>? certificateBindingType,

  /// The ID of the Container App Environment Certificate.
  final pulumi.Input<String?>? certificateId,

  /// The name for this Container App. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateBindingType': ?certificateBindingType,
      'certificateId': ?certificateId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateBindingType: pulumi.decodeOptionalInput(
        map['certificateBindingType'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
