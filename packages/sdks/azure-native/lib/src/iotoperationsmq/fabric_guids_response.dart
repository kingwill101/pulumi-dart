// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Fabric one lake guids.
class const FabricGuidsResponse({
  /// Fabric one lake house guid.
  required final pulumi.Input<String> lakehouseGuid,

  /// Fabric one lake workspace guid.
  required final pulumi.Input<String> workspaceGuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lakehouseGuid': lakehouseGuid,
      'workspaceGuid': workspaceGuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lakehouseGuid: pulumi.decodeInput(
        map['lakehouseGuid'],
        pulumi.decodeString,
      ),
      workspaceGuid: pulumi.decodeInput(
        map['workspaceGuid'],
        pulumi.decodeString,
      ),
    );
  }
}
