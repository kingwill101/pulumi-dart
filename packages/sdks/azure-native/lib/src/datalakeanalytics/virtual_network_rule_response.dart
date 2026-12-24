// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data Lake Analytics  VirtualNetwork Rule information.
class const VirtualNetworkRuleResponse({
  /// The resource identifier.
  required final pulumi.Input<String> id,

  /// The resource name.
  required final pulumi.Input<String> name,

  /// The resource identifier for the subnet
  required final pulumi.Input<String> subnetId,

  /// The resource type.
  required final pulumi.Input<String> type,

  /// The current state of the VirtualNetwork Rule
  required final pulumi.Input<String> virtualNetworkRuleState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'subnetId': subnetId,
      'type': type,
      'virtualNetworkRuleState': virtualNetworkRuleState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualNetworkRuleState: pulumi.decodeInput(
        map['virtualNetworkRuleState'],
        pulumi.decodeString,
      ),
    );
  }
}
