// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectCircuitInfo({
  /// (Output)
  /// Customer-side demarc ID for this circuit.
  final pulumi.Input<String?>? customerDemarcId,

  /// (Output)
  /// Google-assigned unique ID for this circuit. Assigned at circuit turn-up.
  final pulumi.Input<String?>? googleCircuitId,

  /// (Output)
  /// Google-side demarc ID for this circuit. Assigned at circuit turn-up and provided by
  /// Google to the customer in the LOA.
  final pulumi.Input<String?>? googleDemarcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerDemarcId': ?customerDemarcId,
      'googleCircuitId': ?googleCircuitId,
      'googleDemarcId': ?googleDemarcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerDemarcId: pulumi.decodeOptionalInput(
        map['customerDemarcId'],
        pulumi.decodeString,
      ),
      googleCircuitId: pulumi.decodeOptionalInput(
        map['googleCircuitId'],
        pulumi.decodeString,
      ),
      googleDemarcId: pulumi.decodeOptionalInput(
        map['googleDemarcId'],
        pulumi.decodeString,
      ),
    );
  }
}
