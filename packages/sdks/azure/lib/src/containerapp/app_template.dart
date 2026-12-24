// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_template_azure_queue_scale_rule.dart';
import 'app_template_container.dart';
import 'app_template_custom_scale_rule.dart';
import 'app_template_http_scale_rule.dart';
import 'app_template_init_container.dart';
import 'app_template_tcp_scale_rule.dart';
import 'app_template_volume.dart';

class const AppTemplate({
  /// One or more `azureQueueScaleRule` blocks as defined below.
  final pulumi.Input<List<AppTemplateAzureQueueScaleRule>?>?
  azureQueueScaleRules,

  /// One or more `container` blocks as detailed below.
  required final pulumi.Input<List<AppTemplateContainer>> containers,

  /// The number of seconds to wait before scaling down the number of instances again. Defaults to `300`.
  final pulumi.Input<int?>? cooldownPeriodInSeconds,

  /// One or more `customScaleRule` blocks as defined below.
  final pulumi.Input<List<AppTemplateCustomScaleRule>?>? customScaleRules,

  /// One or more `httpScaleRule` blocks as defined below.
  final pulumi.Input<List<AppTemplateHttpScaleRule>?>? httpScaleRules,

  /// The definition of an init container that is part of the group as documented in the `initContainer` block below.
  final pulumi.Input<List<AppTemplateInitContainer>?>? initContainers,

  /// The maximum number of replicas for this container.
  final pulumi.Input<int?>? maxReplicas,

  /// The minimum number of replicas for this container.
  final pulumi.Input<int?>? minReplicas,

  /// The interval in seconds used for polling KEDA. Defaults to `30`.
  final pulumi.Input<int?>? pollingIntervalInSeconds,

  /// The suffix for the revision. This value must be unique for the lifetime of the Resource. If omitted the service will use a hash function to create one.
  final pulumi.Input<String?>? revisionSuffix,

  /// One or more `tcpScaleRule` blocks as defined below.
  final pulumi.Input<List<AppTemplateTcpScaleRule>?>? tcpScaleRules,

  /// The time in seconds after the container is sent the termination signal before the process if forcibly killed.
  final pulumi.Input<int?>? terminationGracePeriodSeconds,

  /// A `volume` block as detailed below.
  final pulumi.Input<List<AppTemplateVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureQueueScaleRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppTemplateAzureQueueScaleRule>,
            List<Map<String, dynamic>>
          >(
            azureQueueScaleRules,
            (value) =>
                pulumi.Input.encodeList<
                  AppTemplateAzureQueueScaleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containers':
          pulumi.Input.mapInputValue<
            List<AppTemplateContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  AppTemplateContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cooldownPeriodInSeconds': ?cooldownPeriodInSeconds,
      'customScaleRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppTemplateCustomScaleRule>,
            List<Map<String, dynamic>>
          >(
            customScaleRules,
            (value) =>
                pulumi.Input.encodeList<
                  AppTemplateCustomScaleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpScaleRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppTemplateHttpScaleRule>,
            List<Map<String, dynamic>>
          >(
            httpScaleRules,
            (value) =>
                pulumi.Input.encodeList<
                  AppTemplateHttpScaleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initContainers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppTemplateInitContainer>,
            List<Map<String, dynamic>>
          >(
            initContainers,
            (value) =>
                pulumi.Input.encodeList<
                  AppTemplateInitContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxReplicas': ?maxReplicas,
      'minReplicas': ?minReplicas,
      'pollingIntervalInSeconds': ?pollingIntervalInSeconds,
      'revisionSuffix': ?revisionSuffix,
      'tcpScaleRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppTemplateTcpScaleRule>,
            List<Map<String, dynamic>>
          >(
            tcpScaleRules,
            (value) =>
                pulumi.Input.encodeList<
                  AppTemplateTcpScaleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'terminationGracePeriodSeconds': ?terminationGracePeriodSeconds,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppTemplateVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  AppTemplateVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureQueueScaleRules: pulumi.decodeOptionalInput(
        map['azureQueueScaleRules'],
        (value) => pulumi.decodeObjectList(
          value,
          AppTemplateAzureQueueScaleRule.fromMap,
        ),
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, AppTemplateContainer.fromMap),
      ),
      cooldownPeriodInSeconds: pulumi.decodeOptionalInput(
        map['cooldownPeriodInSeconds'],
        pulumi.decodeInt,
      ),
      customScaleRules: pulumi.decodeOptionalInput(
        map['customScaleRules'],
        (value) =>
            pulumi.decodeObjectList(value, AppTemplateCustomScaleRule.fromMap),
      ),
      httpScaleRules: pulumi.decodeOptionalInput(
        map['httpScaleRules'],
        (value) =>
            pulumi.decodeObjectList(value, AppTemplateHttpScaleRule.fromMap),
      ),
      initContainers: pulumi.decodeOptionalInput(
        map['initContainers'],
        (value) =>
            pulumi.decodeObjectList(value, AppTemplateInitContainer.fromMap),
      ),
      maxReplicas: pulumi.decodeOptionalInput(
        map['maxReplicas'],
        pulumi.decodeInt,
      ),
      minReplicas: pulumi.decodeOptionalInput(
        map['minReplicas'],
        pulumi.decodeInt,
      ),
      pollingIntervalInSeconds: pulumi.decodeOptionalInput(
        map['pollingIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      revisionSuffix: pulumi.decodeOptionalInput(
        map['revisionSuffix'],
        pulumi.decodeString,
      ),
      tcpScaleRules: pulumi.decodeOptionalInput(
        map['tcpScaleRules'],
        (value) =>
            pulumi.decodeObjectList(value, AppTemplateTcpScaleRule.fromMap),
      ),
      terminationGracePeriodSeconds: pulumi.decodeOptionalInput(
        map['terminationGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, AppTemplateVolume.fromMap),
      ),
    );
  }
}
