// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_auto_branch_creation_config.dart';
import 'app_cache_config.dart';
import 'app_custom_rule.dart';
import 'app_job_config.dart';

/// {@template pulumi_amplify_app_app_args_doc}
/// The set of arguments for App.
/// {@endtemplate}
/// {@macro pulumi_amplify_app_app_args_doc}
class const AppArgs({
  /// Personal access token for a third-party source control system for an Amplify app. This token must have write access to the relevant repo to create a webhook and a read-only deploy key for the Amplify project. The token is not stored, so after applying this attribute can be removed and the setup token deleted.
  final pulumi.Input<String?>? accessToken,

  /// Automated branch creation configuration for an Amplify app. See `autoBranchCreationConfig` Block for details.
  final pulumi.Input<AppAutoBranchCreationConfig?>? autoBranchCreationConfig,

  /// Automated branch creation glob patterns for an Amplify app.
  final pulumi.Input<List<String>?>? autoBranchCreationPatterns,

  /// Credentials for basic authorization for an Amplify app.
  final pulumi.Input<String?>? basicAuthCredentials,

  /// The [build specification](https://docs.aws.amazon.com/amplify/latest/userguide/build-settings.html) (build spec) for an Amplify app.
  final pulumi.Input<String?>? buildSpec,

  /// Cache configuration for the Amplify app. See `cacheConfig` Block for details.
  final pulumi.Input<AppCacheConfig?>? cacheConfig,

  /// AWS Identity and Access Management (IAM) SSR compute role for an Amplify app.
  final pulumi.Input<String?>? computeRoleArn,

  /// The [custom HTTP headers](https://docs.aws.amazon.com/amplify/latest/userguide/custom-headers.html) for an Amplify app.
  final pulumi.Input<String?>? customHeaders,

  /// Custom rewrite and redirect rules for an Amplify app. See `customRule` Block for details.
  final pulumi.Input<List<AppCustomRule>?>? customRules,

  /// Description for an Amplify app.
  final pulumi.Input<String?>? description,

  /// Enables automated branch creation for an Amplify app.
  final pulumi.Input<bool?>? enableAutoBranchCreation,

  /// Enables basic authorization for an Amplify app. This will apply to all branches that are part of this app.
  final pulumi.Input<bool?>? enableBasicAuth,

  /// Enables auto-building of branches for the Amplify App.
  final pulumi.Input<bool?>? enableBranchAutoBuild,

  /// Automatically disconnects a branch in the Amplify Console when you delete a branch from your Git repository.
  final pulumi.Input<bool?>? enableBranchAutoDeletion,

  /// Environment variables map for an Amplify app.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// AWS Identity and Access Management (IAM) service role for an Amplify app.
  final pulumi.Input<String?>? iamServiceRoleArn,

  /// Used to configure the [Amplify Application build instance compute type](https://docs.aws.amazon.com/amplify/latest/APIReference/API_JobConfig.html#amplify-Type-JobConfig-buildComputeType). See `jobConfig` Block for details.
  final pulumi.Input<AppJobConfig?>? jobConfig,

  /// Name for an Amplify app.
  final pulumi.Input<String?>? name,

  /// OAuth token for a third-party source control system for an Amplify app. The OAuth token is used to create a webhook and a read-only deploy key. The OAuth token is not stored.
  final pulumi.Input<String?>? oauthToken,

  /// Platform or framework for an Amplify app. Valid values: `WEB`, `WEB_COMPUTE`, `WEB_DYNAMIC`. Default value: `WEB`.
  final pulumi.Input<String?>? platform,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Repository for an Amplify app.
  final pulumi.Input<String?>? repository,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'autoBranchCreationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppAutoBranchCreationConfig,
            Map<String, dynamic>
          >(autoBranchCreationConfig, (value) => value.toMap()),
      'autoBranchCreationPatterns': ?autoBranchCreationPatterns,
      'basicAuthCredentials': ?basicAuthCredentials,
      'buildSpec': ?buildSpec,
      'cacheConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppCacheConfig,
            Map<String, dynamic>
          >(cacheConfig, (value) => value.toMap()),
      'computeRoleArn': ?computeRoleArn,
      'customHeaders': ?customHeaders,
      'customRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppCustomRule>,
            List<Map<String, dynamic>>
          >(
            customRules,
            (value) =>
                pulumi.Input.encodeList<AppCustomRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'description': ?description,
      'enableAutoBranchCreation': ?enableAutoBranchCreation,
      'enableBasicAuth': ?enableBasicAuth,
      'enableBranchAutoBuild': ?enableBranchAutoBuild,
      'enableBranchAutoDeletion': ?enableBranchAutoDeletion,
      'environmentVariables': ?environmentVariables,
      'iamServiceRoleArn': ?iamServiceRoleArn,
      'jobConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppJobConfig,
            Map<String, dynamic>
          >(jobConfig, (value) => value.toMap()),
      'name': ?name,
      'oauthToken': ?oauthToken,
      'platform': ?platform,
      'region': ?region,
      'repository': ?repository,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      autoBranchCreationConfig: pulumi.decodeOptionalObjectInput(
        map['autoBranchCreationConfig'],
        AppAutoBranchCreationConfig.fromMap,
      ),
      autoBranchCreationPatterns: pulumi.decodeOptionalInput(
        map['autoBranchCreationPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      basicAuthCredentials: pulumi.decodeOptionalInput(
        map['basicAuthCredentials'],
        pulumi.decodeString,
      ),
      buildSpec: pulumi.decodeOptionalInput(
        map['buildSpec'],
        pulumi.decodeString,
      ),
      cacheConfig: pulumi.decodeOptionalObjectInput(
        map['cacheConfig'],
        AppCacheConfig.fromMap,
      ),
      computeRoleArn: pulumi.decodeOptionalInput(
        map['computeRoleArn'],
        pulumi.decodeString,
      ),
      customHeaders: pulumi.decodeOptionalInput(
        map['customHeaders'],
        pulumi.decodeString,
      ),
      customRules: pulumi.decodeOptionalInput(
        map['customRules'],
        (value) => pulumi.decodeObjectList(value, AppCustomRule.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableAutoBranchCreation: pulumi.decodeOptionalInput(
        map['enableAutoBranchCreation'],
        pulumi.decodeBool,
      ),
      enableBasicAuth: pulumi.decodeOptionalInput(
        map['enableBasicAuth'],
        pulumi.decodeBool,
      ),
      enableBranchAutoBuild: pulumi.decodeOptionalInput(
        map['enableBranchAutoBuild'],
        pulumi.decodeBool,
      ),
      enableBranchAutoDeletion: pulumi.decodeOptionalInput(
        map['enableBranchAutoDeletion'],
        pulumi.decodeBool,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      iamServiceRoleArn: pulumi.decodeOptionalInput(
        map['iamServiceRoleArn'],
        pulumi.decodeString,
      ),
      jobConfig: pulumi.decodeOptionalObjectInput(
        map['jobConfig'],
        AppJobConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oauthToken: pulumi.decodeOptionalInput(
        map['oauthToken'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
