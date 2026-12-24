// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstanceSettingLocationPreference({
  /// A Google App Engine application whose zone to remain in. Must be in the same region as this instance.
  required final pulumi.Input<String> followGaeApplication,

  /// The preferred Compute Engine zone for the secondary/failover
  required final pulumi.Input<String> secondaryZone,

  /// The preferred compute engine zone.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'followGaeApplication': followGaeApplication,
      'secondaryZone': secondaryZone,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      followGaeApplication: pulumi.decodeInput(
        map['followGaeApplication'],
        pulumi.decodeString,
      ),
      secondaryZone: pulumi.decodeInput(
        map['secondaryZone'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
