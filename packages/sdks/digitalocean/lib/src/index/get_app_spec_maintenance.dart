// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecMaintenance({
  /// Indicates whether the app should be archived. Setting this to true implies that enabled is set to true.
  final pulumi.Input<bool?>? archive,

  /// Whether to automatically deploy images pushed to DOCR.
  final pulumi.Input<bool?>? enabled,

  /// A custom offline page to display when maintenance mode is enabled or the app is archived.
  final pulumi.Input<String?>? offlinePageUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archive': ?archive,
      'enabled': ?enabled,
      'offlinePageUrl': ?offlinePageUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archive: pulumi.decodeOptionalInput(map['archive'], pulumi.decodeBool),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      offlinePageUrl: pulumi.decodeOptionalInput(
        map['offlinePageUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
