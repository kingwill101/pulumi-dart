// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcp_project_details_response.dart';

/// The GCP project connector environment data
class const GcpProjectEnvironmentDataResponse({
  /// The type of the environment data.
  /// Expected value is 'GcpProject'.
  required final pulumi.Input<String> environmentType,

  /// The Gcp project's organizational data
  final pulumi.Input<dynamic>? organizationalData,

  /// The Gcp project's details
  final pulumi.Input<GcpProjectDetailsResponse?>? projectDetails,

  /// Scan interval in hours (value should be between 1-hour to 24-hours)
  final pulumi.Input<double?>? scanInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentType': environmentType,
      'organizationalData': ?organizationalData,
      'projectDetails':
          ?pulumi.Input.mapOptionalInputValue<
            GcpProjectDetailsResponse,
            Map<String, dynamic>
          >(projectDetails, (value) => value.toMap()),
      'scanInterval': ?scanInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      organizationalData: pulumi.decodeOptionalInput(
        map['organizationalData'],
        (value) => value,
      ),
      projectDetails: pulumi.decodeOptionalObjectInput(
        map['projectDetails'],
        GcpProjectDetailsResponse.fromMap,
      ),
      scanInterval: pulumi.decodeOptionalInput(
        map['scanInterval'],
        pulumi.decodeNumber,
      ),
    );
  }
}
