// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_license_details.dart';

/// Describes the properties of a License.
class const LicenseDetails({
  /// Describes the edition of the license. The values are either Standard or Datacenter.
  final pulumi.Input<dynamic>? edition,

  /// Describes the number of processors.
  final pulumi.Input<int?>? processors,

  /// Describes the state of the license.
  final pulumi.Input<dynamic>? state,

  /// Describes the license target server.
  final pulumi.Input<dynamic>? target,

  /// Describes the license core type (pCore or vCore).
  final pulumi.Input<dynamic>? type,

  /// A list of volume license details.
  final pulumi.Input<List<VolumeLicenseDetails>?>? volumeLicenseDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edition': ?edition,
      'processors': ?processors,
      'state': ?state,
      'target': ?target,
      'type': ?type,
      'volumeLicenseDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeLicenseDetails>,
            List<Map<String, dynamic>>
          >(
            volumeLicenseDetails,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeLicenseDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edition: pulumi.decodeOptionalInput(map['edition'], (value) => value),
      processors: pulumi.decodeOptionalInput(
        map['processors'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      target: pulumi.decodeOptionalInput(map['target'], (value) => value),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      volumeLicenseDetails: pulumi.decodeOptionalInput(
        map['volumeLicenseDetails'],
        (value) => pulumi.decodeObjectList(value, VolumeLicenseDetails.fromMap),
      ),
    );
  }
}
