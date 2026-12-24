// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_human_agent_handoff_config_live_person_config.dart';
import 'google_cloud_dialogflow_v2_human_agent_handoff_config_salesforce_live_agent_config.dart';

/// Defines the hand off to a live agent, typically on which external agent service provider to connect to a conversation. Currently, this feature is not general available, please contact Google to get access.
class const GoogleCloudDialogflowV2HumanAgentHandoffConfig({
  /// Uses LivePerson (https://www.liveperson.com).
  final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentHandoffConfigLivePersonConfig?
  >?
  livePersonConfig,

  /// Uses Salesforce Live Agent.
  final pulumi.Input<
    GoogleCloudDialogflowV2HumanAgentHandoffConfigSalesforceLiveAgentConfig?
  >?
  salesforceLiveAgentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'livePersonConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2HumanAgentHandoffConfigLivePersonConfig,
            Map<String, dynamic>
          >(livePersonConfig, (value) => value.toMap()),
      'salesforceLiveAgentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2HumanAgentHandoffConfigSalesforceLiveAgentConfig,
            Map<String, dynamic>
          >(salesforceLiveAgentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      livePersonConfig: pulumi.decodeOptionalObjectInput(
        map['livePersonConfig'],
        GoogleCloudDialogflowV2HumanAgentHandoffConfigLivePersonConfig.fromMap,
      ),
      salesforceLiveAgentConfig: pulumi.decodeOptionalObjectInput(
        map['salesforceLiveAgentConfig'],
        GoogleCloudDialogflowV2HumanAgentHandoffConfigSalesforceLiveAgentConfig
            .fromMap,
      ),
    );
  }
}
