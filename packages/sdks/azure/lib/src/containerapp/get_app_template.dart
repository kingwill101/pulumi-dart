// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_template_azure_queue_scale_rule.dart';
import 'get_app_template_container.dart';
import 'get_app_template_custom_scale_rule.dart';
import 'get_app_template_http_scale_rule.dart';
import 'get_app_template_init_container.dart';
import 'get_app_template_tcp_scale_rule.dart';
import 'get_app_template_volume.dart';

class const GetAppTemplate({
  required final pulumi.Input<List<GetAppTemplateAzureQueueScaleRule>>
  azureQueueScaleRules,

  /// One or more `container` blocks as detailed below.
  required final pulumi.Input<List<GetAppTemplateContainer>> containers,

  /// The number of seconds to wait before scaling down the number of instances again.
  required final pulumi.Input<int> cooldownPeriodInSeconds,
  final pulumi.Input<List<GetAppTemplateCustomScaleRule>?>? customScaleRules,
  required final pulumi.Input<List<GetAppTemplateHttpScaleRule>> httpScaleRules,

  /// One or more `initContainer` blocks as detailed below.
  required final pulumi.Input<List<GetAppTemplateInitContainer>> initContainers,

  /// The maximum number of replicas for this container.
  required final pulumi.Input<int> maxReplicas,

  /// The minimum number of replicas for this container.
  required final pulumi.Input<int> minReplicas,

  /// The interval in seconds used for polling KEDA.
  required final pulumi.Input<int> pollingIntervalInSeconds,

  /// The suffix string to which this `trafficWeight` applies.
  required final pulumi.Input<String> revisionSuffix,
  required final pulumi.Input<List<GetAppTemplateTcpScaleRule>> tcpScaleRules,

  /// The time in seconds after the container is sent the termination signal before the process if forcibly killed.
  required final pulumi.Input<int> terminationGracePeriodSeconds,

  /// A `volume` block as detailed below.
  required final pulumi.Input<List<GetAppTemplateVolume>> volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureQueueScaleRules':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateAzureQueueScaleRule>,
            List<Map<String, dynamic>>
          >(
            azureQueueScaleRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateAzureQueueScaleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containers':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cooldownPeriodInSeconds': cooldownPeriodInSeconds,
      'customScaleRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppTemplateCustomScaleRule>,
            List<Map<String, dynamic>>
          >(
            customScaleRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateCustomScaleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpScaleRules':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateHttpScaleRule>,
            List<Map<String, dynamic>>
          >(
            httpScaleRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateHttpScaleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initContainers':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateInitContainer>,
            List<Map<String, dynamic>>
          >(
            initContainers,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateInitContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxReplicas': maxReplicas,
      'minReplicas': minReplicas,
      'pollingIntervalInSeconds': pollingIntervalInSeconds,
      'revisionSuffix': revisionSuffix,
      'tcpScaleRules':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateTcpScaleRule>,
            List<Map<String, dynamic>>
          >(
            tcpScaleRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateTcpScaleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'terminationGracePeriodSeconds': terminationGracePeriodSeconds,
      'volumes':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureQueueScaleRules: pulumi.decodeInput(
        map['azureQueueScaleRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateAzureQueueScaleRule.fromMap,
        ),
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppTemplateContainer.fromMap),
      ),
      cooldownPeriodInSeconds: pulumi.decodeInput(
        map['cooldownPeriodInSeconds'],
        pulumi.decodeInt,
      ),
      customScaleRules: pulumi.decodeOptionalInput(
        map['customScaleRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateCustomScaleRule.fromMap,
        ),
      ),
      httpScaleRules: pulumi.decodeInput(
        map['httpScaleRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppTemplateHttpScaleRule.fromMap),
      ),
      initContainers: pulumi.decodeInput(
        map['initContainers'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppTemplateInitContainer.fromMap),
      ),
      maxReplicas: pulumi.decodeInput(map['maxReplicas'], pulumi.decodeInt),
      minReplicas: pulumi.decodeInput(map['minReplicas'], pulumi.decodeInt),
      pollingIntervalInSeconds: pulumi.decodeInput(
        map['pollingIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      revisionSuffix: pulumi.decodeInput(
        map['revisionSuffix'],
        pulumi.decodeString,
      ),
      tcpScaleRules: pulumi.decodeInput(
        map['tcpScaleRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppTemplateTcpScaleRule.fromMap),
      ),
      terminationGracePeriodSeconds: pulumi.decodeInput(
        map['terminationGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, GetAppTemplateVolume.fromMap),
      ),
    );
  }
}
