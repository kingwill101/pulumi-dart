// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The source system of the Taxonomy.
class const GoogleCloudDatacatalogV1beta1TaxonomyServiceResponse({
  /// The service agent for the service.
  required final pulumi.Input<String> identity,

  /// The Google Cloud service name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identity': identity, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
