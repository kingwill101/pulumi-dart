// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_resource_spec.dart';

/// {@template pulumi_sagemaker_app_app_args_doc}
/// The set of arguments for App.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_app_app_args_doc}
class const AppArgs({
  /// The name of the app.
  required final pulumi.Input<String> appName,

  /// The type of app. Valid values are `JupyterServer`, `KernelGateway`, `RStudioServerPro`, `RSessionGateway`, `TensorBoard`, `CodeEditor`, `JupyterLab`, `DetailedProfiler`, and `Canvas`.
  required final pulumi.Input<String> appType,

  /// The domain ID.
  required final pulumi.Input<String> domainId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Instance type and the ARN of the SageMaker AI image created on the instance. See Resource Spec below.
  final pulumi.Input<AppResourceSpec?>? resourceSpec,

  /// The name of the space. At least one of `userProfileName` or `spaceName` required.
  final pulumi.Input<String?>? spaceName,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The user profile name. At least one of `userProfileName` or `spaceName` required.
  final pulumi.Input<String?>? userProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': appName,
      'appType': appType,
      'domainId': domainId,
      'region': ?region,
      'resourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AppResourceSpec,
            Map<String, dynamic>
          >(resourceSpec, (value) => value.toMap()),
      'spaceName': ?spaceName,
      'tags': ?tags,
      'userProfileName': ?userProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      appType: pulumi.decodeInput(map['appType'], pulumi.decodeString),
      domainId: pulumi.decodeInput(map['domainId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceSpec: pulumi.decodeOptionalObjectInput(
        map['resourceSpec'],
        AppResourceSpec.fromMap,
      ),
      spaceName: pulumi.decodeOptionalInput(
        map['spaceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userProfileName: pulumi.decodeOptionalInput(
        map['userProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
