// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAliasRoutingConfiguration({
  required final pulumi.Input<String> stateMachineVersionArn,
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stateMachineVersionArn': stateMachineVersionArn,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stateMachineVersionArn: pulumi.decodeInput(
        map['stateMachineVersionArn'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
