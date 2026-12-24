// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The exposure status of the connector to the customers.
class const ConnectorDefinitionsAvailabilityResponse({
  /// Gets or sets a value indicating whether the connector is preview.
  final pulumi.Input<bool?>? isPreview,

  /// The exposure status of the connector to the customers. Available values are 0-4 (0=None, 1=Available, 2=FeatureFlag, 3=Internal).
  final pulumi.Input<int?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isPreview': ?isPreview, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isPreview: pulumi.decodeOptionalInput(
        map['isPreview'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeInt),
    );
  }
}
