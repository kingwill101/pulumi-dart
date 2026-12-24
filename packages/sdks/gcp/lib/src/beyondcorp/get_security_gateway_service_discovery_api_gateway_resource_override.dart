import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecurityGatewayServiceDiscoveryApiGatewayResourceOverride({
  /// Contains uri path fragment where HTTP request is sent.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(path: pulumi.decodeInput(map['path'], pulumi.decodeString));
  }
}
