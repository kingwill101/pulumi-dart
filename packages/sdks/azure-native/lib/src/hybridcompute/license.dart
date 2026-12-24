// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_details.dart';

/// Describes a license in a hybrid machine.
class const License({
  /// Describes the properties of a License.
  final pulumi.Input<LicenseDetails?>? licenseDetails,

  /// The type of the license resource.
  final pulumi.Input<dynamic>? licenseType,

  /// The geo-location where the resource lives
  required final pulumi.Input<String> location,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Describes the tenant id.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseDetails':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseDetails,
            Map<String, dynamic>
          >(licenseDetails, (value) => value.toMap()),
      'licenseType': ?licenseType,
      'location': location,
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseDetails: pulumi.decodeOptionalObjectInput(
        map['licenseDetails'],
        LicenseDetails.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        (value) => value,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
