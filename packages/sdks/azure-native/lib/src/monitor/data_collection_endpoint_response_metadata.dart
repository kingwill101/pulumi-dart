// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for the resource. This property is READ-ONLY.
class const DataCollectionEndpointResponseMetadata({
  /// Azure offering managing this resource on-behalf-of customer.
  required final pulumi.Input<String> provisionedBy,

  /// Resource Id of azure offering managing this resource on-behalf-of customer.
  required final pulumi.Input<String> provisionedByResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisionedBy': provisionedBy,
      'provisionedByResourceId': provisionedByResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisionedBy: pulumi.decodeInput(
        map['provisionedBy'],
        pulumi.decodeString,
      ),
      provisionedByResourceId: pulumi.decodeInput(
        map['provisionedByResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
