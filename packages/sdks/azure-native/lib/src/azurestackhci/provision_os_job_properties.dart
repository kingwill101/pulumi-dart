// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provisioning_request.dart';

/// Represents the properties of an Azure Linux restricted operating environment Provision Os job.
class const ProvisionOsJobProperties({
  /// Deployment mode to trigger job.
  final pulumi.Input<dynamic>? deploymentMode,

  /// Job Type supported.
  /// Expected value is 'ProvisionOs'.
  required final pulumi.Input<String> jobType,

  /// Os Provisioning request.
  required final pulumi.Input<ProvisioningRequest> provisioningRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentMode': ?deploymentMode,
      'jobType': jobType,
      'provisioningRequest':
          pulumi.Input.mapInputValue<ProvisioningRequest, Map<String, dynamic>>(
            provisioningRequest,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        (value) => value,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      provisioningRequest: pulumi.decodeObjectInput(
        map['provisioningRequest'],
        ProvisioningRequest.fromMap,
      ),
    );
  }
}
