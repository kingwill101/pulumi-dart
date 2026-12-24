// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workteam_member_definition.dart';
import 'workteam_notification_configuration.dart';
import 'workteam_worker_access_configuration.dart';

/// {@template pulumi_sagemaker_workteam_workteam_args_doc}
/// The set of arguments for Workteam.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_workteam_workteam_args_doc}
class const WorkteamArgs({
  /// A description of the work team.
  required final pulumi.Input<String> description,

  /// A list of Member Definitions that contains objects that identify the workers that make up the work team. Workforces can be created using Amazon Cognito or your own OIDC Identity Provider (IdP). For private workforces created using Amazon Cognito use `cognitoMemberDefinition`. For workforces created using your own OIDC identity provider (IdP) use `oidcMemberDefinition`. Do not provide input for both of these parameters in a single request. see Member Definition details below.
  required final pulumi.Input<List<WorkteamMemberDefinition>> memberDefinitions,

  /// Configures notification of workers regarding available or expiring work items. see Notification Configuration details below.
  final pulumi.Input<WorkteamNotificationConfiguration?>?
  notificationConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Use this optional parameter to constrain access to an Amazon S3 resource based on the IP address using supported IAM global condition keys. The Amazon S3 resource is accessed in the worker portal using a Amazon S3 presigned URL. see Worker Access Configuration details below.
  final pulumi.Input<WorkteamWorkerAccessConfiguration?>?
  workerAccessConfiguration,

  /// The name of the workforce.
  final pulumi.Input<String?>? workforceName,

  /// The name of the Workteam (must be unique).
  required final pulumi.Input<String> workteamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'memberDefinitions':
          pulumi.Input.mapInputValue<
            List<WorkteamMemberDefinition>,
            List<Map<String, dynamic>>
          >(
            memberDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  WorkteamMemberDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notificationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkteamNotificationConfiguration,
            Map<String, dynamic>
          >(notificationConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'workerAccessConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkteamWorkerAccessConfiguration,
            Map<String, dynamic>
          >(workerAccessConfiguration, (value) => value.toMap()),
      'workforceName': ?workforceName,
      'workteamName': workteamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      memberDefinitions: pulumi.decodeInput(
        map['memberDefinitions'],
        (value) =>
            pulumi.decodeObjectList(value, WorkteamMemberDefinition.fromMap),
      ),
      notificationConfiguration: pulumi.decodeOptionalObjectInput(
        map['notificationConfiguration'],
        WorkteamNotificationConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerAccessConfiguration: pulumi.decodeOptionalObjectInput(
        map['workerAccessConfiguration'],
        WorkteamWorkerAccessConfiguration.fromMap,
      ),
      workforceName: pulumi.decodeOptionalInput(
        map['workforceName'],
        pulumi.decodeString,
      ),
      workteamName: pulumi.decodeInput(
        map['workteamName'],
        pulumi.decodeString,
      ),
    );
  }
}
