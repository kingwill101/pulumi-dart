// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRouteTableAssociation({
  /// ID of an Internet Gateway or Virtual Private Gateway which is connected to the Route Table (not exported if not passed as a parameter).
  required final pulumi.Input<String> gatewayId,

  /// Whether the association is due to the main route table.
  required final pulumi.Input<bool> main,

  /// Association ID.
  required final pulumi.Input<String> routeTableAssociationId,

  /// ID of the specific Route Table to retrieve.
  required final pulumi.Input<String> routeTableId,

  /// ID of a Subnet which is connected to the Route Table (not exported if not passed as a parameter).
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayId': gatewayId,
      'main': main,
      'routeTableAssociationId': routeTableAssociationId,
      'routeTableId': routeTableId,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      main: pulumi.decodeInput(map['main'], pulumi.decodeBool),
      routeTableAssociationId: pulumi.decodeInput(
        map['routeTableAssociationId'],
        pulumi.decodeString,
      ),
      routeTableId: pulumi.decodeInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
