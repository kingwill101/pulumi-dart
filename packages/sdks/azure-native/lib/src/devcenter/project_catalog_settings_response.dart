// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings to be used when associating a project with a catalog.
class const ProjectCatalogSettingsResponse({
  /// Indicates catalog item types that can be synced.
  final pulumi.Input<List<String>?>? catalogItemSyncTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'catalogItemSyncTypes': ?catalogItemSyncTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogItemSyncTypes: pulumi.decodeOptionalInput(
        map['catalogItemSyncTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
