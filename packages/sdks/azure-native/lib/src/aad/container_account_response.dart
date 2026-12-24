// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container Account Description
class const ContainerAccountResponse({
  /// The account name
  final pulumi.Input<String?>? accountName,

  /// The account password
  final pulumi.Input<String?>? password,

  /// The account spn
  final pulumi.Input<String?>? spn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'password': ?password,
      'spn': ?spn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      spn: pulumi.decodeOptionalInput(map['spn'], pulumi.decodeString),
    );
  }
}
