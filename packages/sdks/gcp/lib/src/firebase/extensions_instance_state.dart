// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extensions_instance_config.dart';
import 'extensions_instance_error_status.dart';
import 'extensions_instance_runtime_data.dart';

/// Input properties used for looking up and filtering ExtensionsInstance resources.
class const ExtensionsInstanceState({
  /// The current Config of the Extension Instance.
  /// Structure is documented below.
  final pulumi.Input<ExtensionsInstanceConfig?>? config,

  /// The time at which the Extension Instance was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// If this Instance has `state: ERRORED`, the error messages
  /// will be found here.
  /// Structure is documented below.
  final pulumi.Input<List<ExtensionsInstanceErrorStatus>?>? errorStatuses,

  /// A weak etag that is computed by the server based on other configuration
  /// values and may be sent on update and delete requests to ensure the
  /// client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// The ID to use for the Extension Instance, which will become the final
  /// component of the instance's name.
  final pulumi.Input<String?>? instanceId,

  /// The name of the last operation that acted on this Extension
  /// Instance
  final pulumi.Input<String?>? lastOperationName,

  /// The type of the last operation that acted on the Extension Instance.
  final pulumi.Input<String?>? lastOperationType,

  /// The fully-qualified resource name of the Extension Instance.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Data set by the extension instance at runtime.
  /// Structure is documented below.
  final pulumi.Input<List<ExtensionsInstanceRuntimeData>?>? runtimeDatas,

  /// The email of the service account to be used at runtime by compute resources
  /// created for the operation of the Extension instance.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// The processing state of the extension instance.
  final pulumi.Input<String?>? state,

  /// The time at which the Extension Instance was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ExtensionsInstanceConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'errorStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExtensionsInstanceErrorStatus>,
            List<Map<String, dynamic>>
          >(
            errorStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  ExtensionsInstanceErrorStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': ?etag,
      'instanceId': ?instanceId,
      'lastOperationName': ?lastOperationName,
      'lastOperationType': ?lastOperationType,
      'name': ?name,
      'project': ?project,
      'runtimeDatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExtensionsInstanceRuntimeData>,
            List<Map<String, dynamic>>
          >(
            runtimeDatas,
            (value) =>
                pulumi.Input.encodeList<
                  ExtensionsInstanceRuntimeData,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountEmail': ?serviceAccountEmail,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ExtensionsInstanceConfig.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      errorStatuses: pulumi.decodeOptionalInput(
        map['errorStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          ExtensionsInstanceErrorStatus.fromMap,
        ),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      lastOperationName: pulumi.decodeOptionalInput(
        map['lastOperationName'],
        pulumi.decodeString,
      ),
      lastOperationType: pulumi.decodeOptionalInput(
        map['lastOperationType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      runtimeDatas: pulumi.decodeOptionalInput(
        map['runtimeDatas'],
        (value) => pulumi.decodeObjectList(
          value,
          ExtensionsInstanceRuntimeData.fromMap,
        ),
      ),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
