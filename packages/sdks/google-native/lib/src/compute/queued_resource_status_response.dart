// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queued_resource_status_failed_data_response.dart';
import 'queuing_policy_response.dart';

/// [Output only] Result of queuing and provisioning based on deferred capacity.
class const QueuedResourceStatusResponse({
  /// Additional status detail for the FAILED state.
  required final pulumi.Input<QueuedResourceStatusFailedDataResponse>
  failedData,

  /// [Output only] Fully qualified URL of the provisioning GCE operation to track the provisioning along with provisioning errors. The referenced operation may not exist after having been deleted or expired.
  required final pulumi.Input<List<String>> provisioningOperations,

  /// Constraints for the time when the resource(s) start provisioning. Always exposed as absolute times.
  required final pulumi.Input<QueuingPolicyResponse> queuingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failedData':
          pulumi.Input.mapInputValue<
            QueuedResourceStatusFailedDataResponse,
            Map<String, dynamic>
          >(failedData, (value) => value.toMap()),
      'provisioningOperations': provisioningOperations,
      'queuingPolicy':
          pulumi.Input.mapInputValue<
            QueuingPolicyResponse,
            Map<String, dynamic>
          >(queuingPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedData: pulumi.decodeObjectInput(
        map['failedData'],
        QueuedResourceStatusFailedDataResponse.fromMap,
      ),
      provisioningOperations: pulumi.decodeInput(
        map['provisioningOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queuingPolicy: pulumi.decodeObjectInput(
        map['queuingPolicy'],
        QueuingPolicyResponse.fromMap,
      ),
    );
  }
}
