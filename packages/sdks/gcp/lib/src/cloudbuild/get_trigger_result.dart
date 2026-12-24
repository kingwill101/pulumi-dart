// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_approval_config.dart';
import 'get_trigger_bitbucket_server_trigger_config.dart';
import 'get_trigger_build.dart';
import 'get_trigger_developer_connect_event_config.dart';
import 'get_trigger_git_file_source.dart';
import 'get_trigger_github.dart';
import 'get_trigger_pubsub_config.dart';
import 'get_trigger_repository_event_config.dart';
import 'get_trigger_source_to_build.dart';
import 'get_trigger_trigger_template.dart';
import 'get_trigger_webhook_config.dart';

/// Result data returned by getTrigger.
class const GetTriggerResult({
  final List<GetTriggerApprovalConfig>? approvalConfigs,
  final List<GetTriggerBitbucketServerTriggerConfig>?
  bitbucketServerTriggerConfigs,
  final List<GetTriggerBuild>? builds,
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final List<GetTriggerDeveloperConnectEventConfig>?
  developerConnectEventConfigs,
  final bool? disabled,
  final String? filename,
  final String? filter,
  final List<GetTriggerGitFileSource>? gitFileSources,
  final List<GetTriggerGithub>? githubs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<String>? ignoredFiles,
  final String? includeBuildLogs,
  final List<String>? includedFiles,
  final String? location,
  final String? name,
  final String? project,
  final List<GetTriggerPubsubConfig>? pubsubConfigs,
  final List<GetTriggerRepositoryEventConfig>? repositoryEventConfigs,
  final String? serviceAccount,
  final List<GetTriggerSourceToBuild>? sourceToBuilds,
  final Map<String, String>? substitutions,
  final List<String>? tags,
  final String? triggerId,
  final List<GetTriggerTriggerTemplate>? triggerTemplates,
  final List<GetTriggerWebhookConfig>? webhookConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalConfigs': ?switch (approvalConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTriggerApprovalConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'bitbucketServerTriggerConfigs': ?switch (bitbucketServerTriggerConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTriggerBitbucketServerTriggerConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'builds': ?switch (builds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTriggerBuild, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'developerConnectEventConfigs': ?switch (developerConnectEventConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTriggerDeveloperConnectEventConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'disabled': ?disabled,
      'filename': ?filename,
      'filter': ?filter,
      'gitFileSources': ?switch (gitFileSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTriggerGitFileSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'githubs': ?switch (githubs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTriggerGithub, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ignoredFiles': ?ignoredFiles,
      'includeBuildLogs': ?includeBuildLogs,
      'includedFiles': ?includedFiles,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pubsubConfigs': ?switch (pubsubConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTriggerPubsubConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'repositoryEventConfigs': ?switch (repositoryEventConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTriggerRepositoryEventConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceAccount': ?serviceAccount,
      'sourceToBuilds': ?switch (sourceToBuilds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTriggerSourceToBuild,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'substitutions': ?substitutions,
      'tags': ?tags,
      'triggerId': ?triggerId,
      'triggerTemplates': ?switch (triggerTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTriggerTriggerTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'webhookConfigs': ?switch (webhookConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTriggerWebhookConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalConfigs: pulumi.decodeOptional(
        map['approvalConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerApprovalConfig.fromMap),
      ),
      bitbucketServerTriggerConfigs: pulumi.decodeOptional(
        map['bitbucketServerTriggerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerBitbucketServerTriggerConfig.fromMap,
        ),
      ),
      builds: pulumi.decodeOptional(
        map['builds'],
        (value) => pulumi.decodeObjectList(value, GetTriggerBuild.fromMap),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      developerConnectEventConfigs: pulumi.decodeOptional(
        map['developerConnectEventConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerDeveloperConnectEventConfig.fromMap,
        ),
      ),
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      filename: pulumi.decodeOptional(map['filename'], pulumi.decodeString),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      gitFileSources: pulumi.decodeOptional(
        map['gitFileSources'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerGitFileSource.fromMap),
      ),
      githubs: pulumi.decodeOptional(
        map['githubs'],
        (value) => pulumi.decodeObjectList(value, GetTriggerGithub.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ignoredFiles: pulumi.decodeOptional(
        map['ignoredFiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeBuildLogs: pulumi.decodeOptional(
        map['includeBuildLogs'],
        pulumi.decodeString,
      ),
      includedFiles: pulumi.decodeOptional(
        map['includedFiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pubsubConfigs: pulumi.decodeOptional(
        map['pubsubConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerPubsubConfig.fromMap),
      ),
      repositoryEventConfigs: pulumi.decodeOptional(
        map['repositoryEventConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerRepositoryEventConfig.fromMap,
        ),
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      sourceToBuilds: pulumi.decodeOptional(
        map['sourceToBuilds'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerSourceToBuild.fromMap),
      ),
      substitutions: pulumi.decodeOptional(
        map['substitutions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      triggerId: pulumi.decodeOptional(map['triggerId'], pulumi.decodeString),
      triggerTemplates: pulumi.decodeOptional(
        map['triggerTemplates'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerTriggerTemplate.fromMap),
      ),
      webhookConfigs: pulumi.decodeOptional(
        map['webhookConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerWebhookConfig.fromMap),
      ),
    );
  }
}
