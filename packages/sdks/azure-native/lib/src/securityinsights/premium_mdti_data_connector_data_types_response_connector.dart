// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data type for Microsoft Defender for Threat Intelligence Premium data connector.
class const PremiumMdtiDataConnectorDataTypesResponseConnector({
  /// Describe whether this data type connection is enabled or not.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(state: pulumi.decodeInput(map['state'], pulumi.decodeString));
  }
}
