// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license.dart';

/// Properties for the Machine ESU profile.
class const LicenseProfileMachineInstanceViewEsuProperties({
  /// The assigned license resource.
  final pulumi.Input<License?>? assignedLicense,

  /// Describes the license assignment state (Assigned or NotAssigned).
  final pulumi.Input<dynamic>? licenseAssignmentState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedLicense':
          ?pulumi.Input.mapOptionalInputValue<License, Map<String, dynamic>>(
            assignedLicense,
            (value) => value.toMap(),
          ),
      'licenseAssignmentState': ?licenseAssignmentState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedLicense: pulumi.decodeOptionalObjectInput(
        map['assignedLicense'],
        License.fromMap,
      ),
      licenseAssignmentState: pulumi.decodeOptionalInput(
        map['licenseAssignmentState'],
        (value) => value,
      ),
    );
  }
}
