// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKeyVaultNetworkAcl({
  required final pulumi.Input<String> bypass,
  required final pulumi.Input<String> defaultAction,
  required final pulumi.Input<List<String>> ipRules,
  required final pulumi.Input<List<String>> virtualNetworkSubnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypass': bypass,
      'defaultAction': defaultAction,
      'ipRules': ipRules,
      'virtualNetworkSubnetIds': virtualNetworkSubnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypass: pulumi.decodeInput(map['bypass'], pulumi.decodeString),
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeInput(
        map['ipRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkSubnetIds: pulumi.decodeInput(
        map['virtualNetworkSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
