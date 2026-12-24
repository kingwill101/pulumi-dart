// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the error happened when create or update an image template
class const ProvisioningErrorResponse({
  /// Verbose error message about the provisioning failure
  final pulumi.Input<String?>? message,

  /// Error code of the provisioning failure
  final pulumi.Input<String?>? provisioningErrorCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': ?message,
      'provisioningErrorCode': ?provisioningErrorCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      provisioningErrorCode: pulumi.decodeOptionalInput(
        map['provisioningErrorCode'],
        pulumi.decodeString,
      ),
    );
  }
}
