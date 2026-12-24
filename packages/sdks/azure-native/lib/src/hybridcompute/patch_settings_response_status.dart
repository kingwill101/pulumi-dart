// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Status of the hotpatch capability enrollment or disenrollment.
class const PatchSettingsResponseStatus({
  /// The errors that were encountered during the hotpatch capability enrollment or disenrollment.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// Indicates the current status of the hotpatch being enabled or disabled.
  final pulumi.Input<String?>? hotpatchEnablementStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'hotpatchEnablementStatus': ?hotpatchEnablementStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      hotpatchEnablementStatus: pulumi.decodeOptionalInput(
        map['hotpatchEnablementStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
