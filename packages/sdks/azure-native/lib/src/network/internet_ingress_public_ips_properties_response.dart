import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource Uri of Public Ip for Standard Load Balancer Frontend End.
class const InternetIngressPublicIpsPropertiesResponse({
  /// Resource Uri of Public Ip
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
