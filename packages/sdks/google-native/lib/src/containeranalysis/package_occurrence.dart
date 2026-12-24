// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license.dart';
import 'location.dart';

/// Details on how a particular software package was installed on a system.
class const PackageOccurrence({
  /// Licenses that have been declared by the authors of the package.
  final pulumi.Input<License?>? license,

  /// All of the places within the filesystem versions of this package have been found.
  final pulumi.Input<List<Location>?>? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'license':
          ?pulumi.Input.mapOptionalInputValue<License, Map<String, dynamic>>(
            license,
            (value) => value.toMap(),
          ),
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            List<Location>,
            List<Map<String, dynamic>>
          >(
            location,
            (value) => pulumi.Input.encodeList<Location, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      license: pulumi.decodeOptionalObjectInput(
        map['license'],
        License.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        (value) => pulumi.decodeObjectList(value, Location.fromMap),
      ),
    );
  }
}
