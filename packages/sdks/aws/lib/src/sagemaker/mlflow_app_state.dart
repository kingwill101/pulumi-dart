// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mlflow_app_timeouts.dart';

/// Input properties used for looking up and filtering MlflowApp resources.
class const MlflowAppState({
  /// Indicates whether this MLflow app is the default for the entire account. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? accountDefaultStatus,

  /// ARN of the MLflow App.
  final pulumi.Input<String?>? arn,

  /// S3 URI for a general purpose bucket to use as the MLflow App artifact store.
  final pulumi.Input<String?>? artifactStoreUri,

  /// List of SageMaker domain IDs for which this MLflow App is used as the default.
  final pulumi.Input<List<String>?>? defaultDomainIdLists,

  /// Whether to enable or disable automatic registration of new MLflow models to the SageMaker Model Registry. Valid values are `AutoModelRegistrationEnabled` and `AutoModelRegistrationDisabled`. Defaults to `AutoModelRegistrationDisabled`.
  final pulumi.Input<String?>? modelRegistrationMode,

  /// MLflow app name.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN for an IAM role in your account that the MLflow App uses to access the artifact store in Amazon S3.
  final pulumi.Input<String?>? roleArn,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<MlflowAppTimeouts?>? timeouts,

  /// Day and time of the week in Coordinated Universal Time (UTC) 24-hour standard time that weekly maintenance updates are scheduled. For example: `SUN:03:00`.
  final pulumi.Input<String?>? weeklyMaintenanceWindowStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountDefaultStatus': ?accountDefaultStatus,
      'arn': ?arn,
      'artifactStoreUri': ?artifactStoreUri,
      'defaultDomainIdLists': ?defaultDomainIdLists,
      'modelRegistrationMode': ?modelRegistrationMode,
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MlflowAppTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'weeklyMaintenanceWindowStart': ?weeklyMaintenanceWindowStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountDefaultStatus: pulumi.decodeOptionalInput(
        map['accountDefaultStatus'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      artifactStoreUri: pulumi.decodeOptionalInput(
        map['artifactStoreUri'],
        pulumi.decodeString,
      ),
      defaultDomainIdLists: pulumi.decodeOptionalInput(
        map['defaultDomainIdLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modelRegistrationMode: pulumi.decodeOptionalInput(
        map['modelRegistrationMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MlflowAppTimeouts.fromMap,
      ),
      weeklyMaintenanceWindowStart: pulumi.decodeOptionalInput(
        map['weeklyMaintenanceWindowStart'],
        pulumi.decodeString,
      ),
    );
  }
}
