// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_authentication_configuration.dart';
import 'webhook_filter.dart';

/// {@template pulumi_codepipeline_webhook_webhook_args_doc}
/// The set of arguments for Webhook.
/// {@endtemplate}
/// {@macro pulumi_codepipeline_webhook_webhook_args_doc}
class const WebhookArgs({
  /// The type of authentication  to use. One of `IP`, `GITHUB_HMAC`, or `UNAUTHENTICATED`.
  required final pulumi.Input<String> authentication,

  /// An `auth` block. Required for `IP` and `GITHUB_HMAC`. Auth blocks are documented below.
  final pulumi.Input<WebhookAuthenticationConfiguration?>?
  authenticationConfiguration,

  /// One or more `filter` blocks. Filter blocks are documented below.
  required final pulumi.Input<List<WebhookFilter>> filters,

  /// The name of the webhook.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the action in a pipeline you want to connect to the webhook. The action must be from the source (first) stage of the pipeline.
  required final pulumi.Input<String> targetAction,

  /// The name of the pipeline.
  required final pulumi.Input<String> targetPipeline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': authentication,
      'authenticationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WebhookAuthenticationConfiguration,
            Map<String, dynamic>
          >(authenticationConfiguration, (value) => value.toMap()),
      'filters':
          pulumi.Input.mapInputValue<
            List<WebhookFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<WebhookFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'targetAction': targetAction,
      'targetPipeline': targetPipeline,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeInput(
        map['authentication'],
        pulumi.decodeString,
      ),
      authenticationConfiguration: pulumi.decodeOptionalObjectInput(
        map['authenticationConfiguration'],
        WebhookAuthenticationConfiguration.fromMap,
      ),
      filters: pulumi.decodeInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, WebhookFilter.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetAction: pulumi.decodeInput(
        map['targetAction'],
        pulumi.decodeString,
      ),
      targetPipeline: pulumi.decodeInput(
        map['targetPipeline'],
        pulumi.decodeString,
      ),
    );
  }
}
