// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Project catalog settings for project catalogs under a project associated to this dev center.
class const DevCenterProjectCatalogSettings({
  /// Whether project catalogs associated with projects in this dev center can be configured to sync catalog items.
  final pulumi.Input<dynamic>? catalogItemSyncEnableStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogItemSyncEnableStatus': ?catalogItemSyncEnableStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogItemSyncEnableStatus: pulumi.decodeOptionalInput(
        map['catalogItemSyncEnableStatus'],
        (value) => value,
      ),
    );
  }
}
