// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterSso({
  required final pulumi.Input<String> clientId,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> issuerUrl,
  required final pulumi.Input<bool> required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'enabled': enabled,
      'issuerUrl': issuerUrl,
      'required': required,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      issuerUrl: pulumi.decodeInput(map['issuerUrl'], pulumi.decodeString),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
    );
  }
}
