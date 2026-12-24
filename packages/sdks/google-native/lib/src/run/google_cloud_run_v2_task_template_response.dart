// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_container_response.dart';
import 'google_cloud_run_v2_volume_response.dart';
import 'google_cloud_run_v2_vpc_access_response.dart';

/// TaskTemplate describes the data a task should have when created from a template.
class const GoogleCloudRunV2TaskTemplateResponse({
  /// Holds the single container that defines the unit of execution for this task.
  required final pulumi.Input<List<GoogleCloudRunV2ContainerResponse>>
  containers,

  /// A reference to a customer managed encryption key (CMEK) to use to encrypt this container image. For more information, go to https://cloud.google.com/run/docs/securing/using-cmek
  required final pulumi.Input<String> encryptionKey,

  /// The execution environment being used to host this Task.
  required final pulumi.Input<String> executionEnvironment,

  /// Number of retries allowed per Task, before marking this Task failed. Defaults to 3.
  required final pulumi.Input<int> maxRetries,

  /// Email address of the IAM service account associated with the Task of a Job. The service account represents the identity of the running task, and determines what permissions the task has. If not provided, the task will use the project's default service account.
  required final pulumi.Input<String> serviceAccount,

  /// Max allowed time duration the Task may be active before the system will actively try to mark it failed and kill associated containers. This applies per attempt of a task, meaning each retry can run for the full timeout. Defaults to 600 seconds.
  required final pulumi.Input<String> timeout,

  /// A list of Volumes to make available to containers.
  required final pulumi.Input<List<GoogleCloudRunV2VolumeResponse>> volumes,

  /// VPC Access configuration to use for this Task. For more information, visit https://cloud.google.com/run/docs/configuring/connecting-vpc.
  required final pulumi.Input<GoogleCloudRunV2VpcAccessResponse> vpcAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRunV2ContainerResponse>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV2ContainerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionKey': encryptionKey,
      'executionEnvironment': executionEnvironment,
      'maxRetries': maxRetries,
      'serviceAccount': serviceAccount,
      'timeout': timeout,
      'volumes':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRunV2VolumeResponse>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV2VolumeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcAccess':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2VpcAccessResponse,
            Map<String, dynamic>
          >(vpcAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2ContainerResponse.fromMap,
        ),
      ),
      encryptionKey: pulumi.decodeInput(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      executionEnvironment: pulumi.decodeInput(
        map['executionEnvironment'],
        pulumi.decodeString,
      ),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2VolumeResponse.fromMap,
        ),
      ),
      vpcAccess: pulumi.decodeObjectInput(
        map['vpcAccess'],
        GoogleCloudRunV2VpcAccessResponse.fromMap,
      ),
    );
  }
}
