// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a single physical circuit between the Customer and Google. CircuitInfo objects are created by Google, so all fields are output only.
class const InterconnectCircuitInfoResponseComputeBeta({
  /// Customer-side demarc ID for this circuit.
  required final pulumi.Input<String> customerDemarcId,

  /// Google-assigned unique ID for this circuit. Assigned at circuit turn-up.
  required final pulumi.Input<String> googleCircuitId,

  /// Google-side demarc ID for this circuit. Assigned at circuit turn-up and provided by Google to the customer in the LOA.
  required final pulumi.Input<String> googleDemarcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerDemarcId': customerDemarcId,
      'googleCircuitId': googleCircuitId,
      'googleDemarcId': googleDemarcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerDemarcId: pulumi.decodeInput(
        map['customerDemarcId'],
        pulumi.decodeString,
      ),
      googleCircuitId: pulumi.decodeInput(
        map['googleCircuitId'],
        pulumi.decodeString,
      ),
      googleDemarcId: pulumi.decodeInput(
        map['googleDemarcId'],
        pulumi.decodeString,
      ),
    );
  }
}
