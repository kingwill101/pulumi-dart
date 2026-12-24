// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Region spec details
class const RegionSpecEntityResponse({
  /// Cloud provider name
  final pulumi.Input<String?>? cloud,

  /// Display Name of the region
  final pulumi.Input<String?>? name,
  final pulumi.Input<List<String>?>? packages,

  /// Region name
  final pulumi.Input<String?>? regionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloud': ?cloud,
      'name': ?name,
      'packages': ?packages,
      'regionName': ?regionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloud: pulumi.decodeOptionalInput(map['cloud'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packages: pulumi.decodeOptionalInput(
        map['packages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regionName: pulumi.decodeOptionalInput(
        map['regionName'],
        pulumi.decodeString,
      ),
    );
  }
}
