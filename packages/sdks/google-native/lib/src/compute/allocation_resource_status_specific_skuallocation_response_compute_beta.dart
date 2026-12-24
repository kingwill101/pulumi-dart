import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains Properties set for the reservation.
class const AllocationResourceStatusSpecificSKUAllocationResponseComputeBeta({
  /// ID of the instance template used to populate reservation properties.
  required final pulumi.Input<String> sourceInstanceTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceInstanceTemplateId': sourceInstanceTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceInstanceTemplateId: pulumi.decodeInput(
        map['sourceInstanceTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
