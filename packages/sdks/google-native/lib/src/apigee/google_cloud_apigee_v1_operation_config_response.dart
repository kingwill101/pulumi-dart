// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute_response.dart';
import 'google_cloud_apigee_v1_operation_response.dart';
import 'google_cloud_apigee_v1_quota_response.dart';

/// Binds the resources in an API proxy or remote service with the allowed REST methods and associated quota enforcement.
class const GoogleCloudApigeeV1OperationConfigResponse({
  /// Name of the API proxy or remote service with which the resources, methods, and quota are associated.
  required final pulumi.Input<String> apiSource,

  /// Custom attributes associated with the operation.
  required final pulumi.Input<List<GoogleCloudApigeeV1AttributeResponse>>
  attributes,

  /// List of resource/method pairs for the API proxy or remote service to which quota will applied. **Note**: Currently, you can specify only a single resource/method pair. The call will fail if more than one resource/method pair is provided.
  required final pulumi.Input<List<GoogleCloudApigeeV1OperationResponse>>
  operations,

  /// Quota parameters to be enforced for the resources, methods, and API source combination. If none are specified, quota enforcement will not be done.
  required final pulumi.Input<GoogleCloudApigeeV1QuotaResponse> quota,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiSource': apiSource,
      'attributes':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1AttributeResponse>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1AttributeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operations':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1OperationResponse>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1OperationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quota':
          pulumi.Input.mapInputValue<
            GoogleCloudApigeeV1QuotaResponse,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiSource: pulumi.decodeInput(map['apiSource'], pulumi.decodeString),
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1AttributeResponse.fromMap,
        ),
      ),
      operations: pulumi.decodeInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1OperationResponse.fromMap,
        ),
      ),
      quota: pulumi.decodeObjectInput(
        map['quota'],
        GoogleCloudApigeeV1QuotaResponse.fromMap,
      ),
    );
  }
}
