// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NonResourceAttributes includes the authorization attributes available for non-resource requests to the Authorizer interface
class const NonResourceAttributesPatchAuthorizationK8sIoV1beta1({
  /// Path is the URL path of the request
  final pulumi.Input<String?>? path,

  /// Verb is the standard HTTP verb
  final pulumi.Input<String?>? verb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': ?path, 'verb': ?verb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      verb: pulumi.decodeOptionalInput(map['verb'], pulumi.decodeString),
    );
  }
}
