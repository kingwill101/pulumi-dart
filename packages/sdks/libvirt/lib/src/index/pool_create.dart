// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolCreate({
  /// Experimental: whether to set pool autostart on the host. Defaults to true. Subject to change.
  final pulumi.Input<bool?>? autostart,

  /// Experimental: whether to run StoragePoolBuild for this pool. If unset, provider default behavior applies. Subject to change.
  final pulumi.Input<bool?>? build,

  /// Experimental: whether to start the pool after definition. Defaults to true. Subject to change.
  final pulumi.Input<bool?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autostart': ?autostart,
      'build': ?build,
      'start': ?start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autostart: pulumi.decodeOptionalInput(
        map['autostart'],
        pulumi.decodeBool,
      ),
      build: pulumi.decodeOptionalInput(map['build'], pulumi.decodeBool),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeBool),
    );
  }
}
