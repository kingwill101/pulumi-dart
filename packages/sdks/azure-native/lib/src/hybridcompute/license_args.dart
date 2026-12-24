// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_details.dart';

/// {@template pulumi_hybridcompute_license_args_doc}
/// The set of arguments for License.
/// {@endtemplate}
/// {@macro pulumi_hybridcompute_license_args_doc}
class const LicenseArgs({
  /// Describes the properties of a License.
  final pulumi.Input<LicenseDetails?>? licenseDetails,

  /// The name of the license.
  final pulumi.Input<String?>? licenseName,

  /// The type of the license resource.
  final pulumi.Input<dynamic>? licenseType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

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
      'licenseName': ?licenseName,
      'licenseType': ?licenseType,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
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
      licenseName: pulumi.decodeOptionalInput(
        map['licenseName'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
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
