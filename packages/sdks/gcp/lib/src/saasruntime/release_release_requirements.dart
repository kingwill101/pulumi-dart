// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReleaseReleaseRequirements({
  /// A list of releases from which a unit can be upgraded to this one
  /// (optional). If left empty no constraints will be applied. When provided,
  /// unit upgrade requests to this release will check and enforce this
  /// constraint.
  final pulumi.Input<List<String>?>? upgradeableFromReleases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'upgradeableFromReleases': ?upgradeableFromReleases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      upgradeableFromReleases: pulumi.decodeOptionalInput(
        map['upgradeableFromReleases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
