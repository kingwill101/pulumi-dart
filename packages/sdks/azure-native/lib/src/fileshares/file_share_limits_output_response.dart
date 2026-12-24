// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_limits_response.dart';
import 'file_share_provisioning_constants_response.dart';

/// File share limits API result.
class const FileShareLimitsOutputResponse({
  /// The limits for the file share.
  required final pulumi.Input<FileShareLimitsResponse> limits,

  /// The provisioning constants for the file share.
  required final pulumi.Input<FileShareProvisioningConstantsResponse>
  provisioningConstants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limits':
          pulumi.Input.mapInputValue<
            FileShareLimitsResponse,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'provisioningConstants':
          pulumi.Input.mapInputValue<
            FileShareProvisioningConstantsResponse,
            Map<String, dynamic>
          >(provisioningConstants, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limits: pulumi.decodeObjectInput(
        map['limits'],
        FileShareLimitsResponse.fromMap,
      ),
      provisioningConstants: pulumi.decodeObjectInput(
        map['provisioningConstants'],
        FileShareProvisioningConstantsResponse.fromMap,
      ),
    );
  }
}
