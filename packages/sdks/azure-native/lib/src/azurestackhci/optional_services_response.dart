// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The OptionalServices of AzureStackHCI Cluster.
class const OptionalServicesResponse({
  /// The name of custom location.
  final pulumi.Input<String?>? customLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customLocation': ?customLocation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customLocation: pulumi.decodeOptionalInput(
        map['customLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
