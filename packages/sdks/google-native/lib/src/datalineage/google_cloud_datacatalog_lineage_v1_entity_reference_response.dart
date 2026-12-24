// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The soft reference to everything you can attach a lineage event to.
class const GoogleCloudDatacatalogLineageV1EntityReferenceResponse({
  /// [Fully Qualified Name (FQN)](https://cloud.google.com/data-catalog/docs/fully-qualified-names) of the entity.
  required final pulumi.Input<String> fullyQualifiedName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fullyQualifiedName': fullyQualifiedName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullyQualifiedName: pulumi.decodeInput(
        map['fullyQualifiedName'],
        pulumi.decodeString,
      ),
    );
  }
}
