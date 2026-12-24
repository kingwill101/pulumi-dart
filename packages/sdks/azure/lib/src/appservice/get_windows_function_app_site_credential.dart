// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFunctionAppSiteCredential({
  /// The name of this Windows Function App.
  required final pulumi.Input<String> name,

  /// The Site Credentials Password used for publishing.
  required final pulumi.Input<String> password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'password': password};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
    );
  }
}
