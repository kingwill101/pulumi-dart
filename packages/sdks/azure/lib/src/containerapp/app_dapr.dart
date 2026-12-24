// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppDapr({
  /// The Dapr Application Identifier.
  required final pulumi.Input<String> appId,

  /// The port which the application is listening on. This is the same as the `ingress` port.
  final pulumi.Input<int?>? appPort,

  /// The protocol for the app. Possible values include `http` and `grpc`. Defaults to `http`.
  final pulumi.Input<String?>? appProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appPort': ?appPort,
      'appProtocol': ?appProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appPort: pulumi.decodeOptionalInput(map['appPort'], pulumi.decodeInt),
      appProtocol: pulumi.decodeOptionalInput(
        map['appProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
