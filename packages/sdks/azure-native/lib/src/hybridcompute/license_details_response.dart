// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_license_details_response.dart';

/// Describes the properties of a License.
class const LicenseDetailsResponse({
  /// Describes the number of assigned licenses.
  required final pulumi.Input<int> assignedLicenses,

  /// Describes the edition of the license. The values are either Standard or Datacenter.
  final pulumi.Input<String?>? edition,

  /// Describes the immutable id.
  required final pulumi.Input<String> immutableId,

  /// Describes the number of processors.
  final pulumi.Input<int?>? processors,

  /// Describes the state of the license.
  final pulumi.Input<String?>? state,

  /// Describes the license target server.
  final pulumi.Input<String?>? target,

  /// Describes the license core type (pCore or vCore).
  final pulumi.Input<String?>? type,

  /// A list of volume license details.
  final pulumi.Input<List<VolumeLicenseDetailsResponse>?>? volumeLicenseDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedLicenses': assignedLicenses,
      'edition': ?edition,
      'immutableId': immutableId,
      'processors': ?processors,
      'state': ?state,
      'target': ?target,
      'type': ?type,
      'volumeLicenseDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeLicenseDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            volumeLicenseDetails,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeLicenseDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedLicenses: pulumi.decodeInput(
        map['assignedLicenses'],
        pulumi.decodeInt,
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      immutableId: pulumi.decodeInput(map['immutableId'], pulumi.decodeString),
      processors: pulumi.decodeOptionalInput(
        map['processors'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      volumeLicenseDetails: pulumi.decodeOptionalInput(
        map['volumeLicenseDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          VolumeLicenseDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
