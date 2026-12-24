// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'esu_key_response.dart';
import 'license_response.dart';

/// Properties for the Machine ESU profile.
class const LicenseProfileMachineInstanceViewEsuPropertiesResponse({
  /// The assigned license resource.
  final pulumi.Input<LicenseResponse?>? assignedLicense,

  /// The guid id of the license.
  required final pulumi.Input<String> assignedLicenseImmutableId,

  /// Indicates the eligibility state of Esu.
  required final pulumi.Input<String> esuEligibility,

  /// Indicates whether there is an ESU Key currently active for the machine.
  required final pulumi.Input<String> esuKeyState,

  /// The list of ESU keys.
  required final pulumi.Input<List<EsuKeyResponse>> esuKeys,

  /// Describes the license assignment state (Assigned or NotAssigned).
  final pulumi.Input<String?>? licenseAssignmentState,

  /// The type of the Esu servers.
  required final pulumi.Input<String> serverType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedLicense':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseResponse,
            Map<String, dynamic>
          >(assignedLicense, (value) => value.toMap()),
      'assignedLicenseImmutableId': assignedLicenseImmutableId,
      'esuEligibility': esuEligibility,
      'esuKeyState': esuKeyState,
      'esuKeys':
          pulumi.Input.mapInputValue<
            List<EsuKeyResponse>,
            List<Map<String, dynamic>>
          >(
            esuKeys,
            (value) =>
                pulumi.Input.encodeList<EsuKeyResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'licenseAssignmentState': ?licenseAssignmentState,
      'serverType': serverType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedLicense: pulumi.decodeOptionalObjectInput(
        map['assignedLicense'],
        LicenseResponse.fromMap,
      ),
      assignedLicenseImmutableId: pulumi.decodeInput(
        map['assignedLicenseImmutableId'],
        pulumi.decodeString,
      ),
      esuEligibility: pulumi.decodeInput(
        map['esuEligibility'],
        pulumi.decodeString,
      ),
      esuKeyState: pulumi.decodeInput(map['esuKeyState'], pulumi.decodeString),
      esuKeys: pulumi.decodeInput(
        map['esuKeys'],
        (value) => pulumi.decodeObjectList(value, EsuKeyResponse.fromMap),
      ),
      licenseAssignmentState: pulumi.decodeOptionalInput(
        map['licenseAssignmentState'],
        pulumi.decodeString,
      ),
      serverType: pulumi.decodeInput(map['serverType'], pulumi.decodeString),
    );
  }
}
