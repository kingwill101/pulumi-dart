// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewaySettingsSettingsBodyScanning({
  /// Specify the inspection mode as either `deep` or `shallow`.
  /// Available values: "deep", "shallow".
  required final pulumi.Input<String> inspectionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inspectionMode': inspectionMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inspectionMode: pulumi.decodeInput(
        map['inspectionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
