// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsLocationPreference({
  /// A GAE application whose zone to remain
  /// in. Must be in the same region as this instance.
  final pulumi.Input<String?>? followGaeApplication,

  /// The preferred Compute Engine zone for the secondary/failover.
  final pulumi.Input<String?>? secondaryZone,

  /// The preferred compute engine
  /// [zone](https://cloud.google.com/compute/docs/zones?hl=en).
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'followGaeApplication': ?followGaeApplication,
      'secondaryZone': ?secondaryZone,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      followGaeApplication: pulumi.decodeOptionalInput(
        map['followGaeApplication'],
        pulumi.decodeString,
      ),
      secondaryZone: pulumi.decodeOptionalInput(
        map['secondaryZone'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
