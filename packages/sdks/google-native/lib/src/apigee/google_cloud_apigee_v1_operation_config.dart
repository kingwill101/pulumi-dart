// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute.dart';
import 'google_cloud_apigee_v1_operation.dart';
import 'google_cloud_apigee_v1_quota.dart';

/// Binds the resources in an API proxy or remote service with the allowed REST methods and associated quota enforcement.
class const GoogleCloudApigeeV1OperationConfig({
  /// Name of the API proxy or remote service with which the resources, methods, and quota are associated.
  required final pulumi.Input<String> apiSource,

  /// Custom attributes associated with the operation.
  final pulumi.Input<List<GoogleCloudApigeeV1Attribute>?>? attributes,

  /// List of resource/method pairs for the API proxy or remote service to which quota will applied. **Note**: Currently, you can specify only a single resource/method pair. The call will fail if more than one resource/method pair is provided.
  final pulumi.Input<List<GoogleCloudApigeeV1Operation>?>? operations,

  /// Quota parameters to be enforced for the resources, methods, and API source combination. If none are specified, quota enforcement will not be done.
  final pulumi.Input<GoogleCloudApigeeV1Quota?>? quota,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiSource': apiSource,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1Attribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1Attribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1Operation>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1Operation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1Quota,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiSource: pulumi.decodeInput(map['apiSource'], pulumi.decodeString),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1Attribute.fromMap,
        ),
      ),
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1Operation.fromMap,
        ),
      ),
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        GoogleCloudApigeeV1Quota.fromMap,
      ),
    );
  }
}
