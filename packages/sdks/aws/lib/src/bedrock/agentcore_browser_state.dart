// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_browser_browser_signing.dart';
import 'agentcore_browser_certificate.dart';
import 'agentcore_browser_enterprise_policy.dart';
import 'agentcore_browser_network_configuration.dart';
import 'agentcore_browser_recording.dart';
import 'agentcore_browser_timeouts.dart';

/// Input properties used for looking up and filtering AgentcoreBrowser resources.
class const AgentcoreBrowserState({
  /// ARN of the Browser.
  final pulumi.Input<String?>? browserArn,

  /// Unique identifier of the Browser.
  final pulumi.Input<String?>? browserId,

  /// Browser signing configuration that enables cryptographic agent identification using HTTP message signatures. See `browserSigning` below.
  final pulumi.Input<AgentcoreBrowserBrowserSigning?>? browserSigning,

  /// Certificates to install in the browser. See `certificate` below.
  final pulumi.Input<List<AgentcoreBrowserCertificate>?>? certificates,

  /// Description of the browser.
  final pulumi.Input<String?>? description,

  /// Enterprise policy files to apply to the browser. See `enterprisePolicy` below.
  final pulumi.Input<List<AgentcoreBrowserEnterprisePolicy>?>?
  enterprisePolicies,

  /// ARN of the IAM role that the browser assumes for execution.
  final pulumi.Input<String?>? executionRoleArn,

  /// Name of the browser.
  final pulumi.Input<String?>? name,

  /// Network configuration for the browser. See `networkConfiguration` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<AgentcoreBrowserNetworkConfiguration?>?
  networkConfiguration,

  /// Recording configuration for browser sessions. See `recording` below.
  final pulumi.Input<AgentcoreBrowserRecording?>? recording,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AgentcoreBrowserTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'browserArn': ?browserArn,
      'browserId': ?browserId,
      'browserSigning':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreBrowserBrowserSigning,
            Map<String, dynamic>
          >(browserSigning, (value) => value.toMap()),
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreBrowserCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreBrowserCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'enterprisePolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreBrowserEnterprisePolicy>,
            List<Map<String, dynamic>>
          >(
            enterprisePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreBrowserEnterprisePolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionRoleArn': ?executionRoleArn,
      'name': ?name,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreBrowserNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'recording':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreBrowserRecording,
            Map<String, dynamic>
          >(recording, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreBrowserTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      browserArn: pulumi.decodeOptionalInput(
        map['browserArn'],
        pulumi.decodeString,
      ),
      browserId: pulumi.decodeOptionalInput(
        map['browserId'],
        pulumi.decodeString,
      ),
      browserSigning: pulumi.decodeOptionalObjectInput(
        map['browserSigning'],
        AgentcoreBrowserBrowserSigning.fromMap,
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) =>
            pulumi.decodeObjectList(value, AgentcoreBrowserCertificate.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enterprisePolicies: pulumi.decodeOptionalInput(
        map['enterprisePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreBrowserEnterprisePolicy.fromMap,
        ),
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        AgentcoreBrowserNetworkConfiguration.fromMap,
      ),
      recording: pulumi.decodeOptionalObjectInput(
        map['recording'],
        AgentcoreBrowserRecording.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
        AgentcoreBrowserTimeouts.fromMap,
      ),
    );
  }
}
