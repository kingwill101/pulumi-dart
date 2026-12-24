// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_instances_instance_setting_ip_configuration_psc_config_psc_auto_connection.dart';

class const GetDatabaseInstancesInstanceSettingIpConfigurationPscConfig({
  /// List of consumer projects that are allow-listed for PSC connections to this instance. This instance can be connected to with PSC from any network in these projects. Each consumer project in this list may be represented by a project number (numeric) or by a project id (alphanumeric).
  required final pulumi.Input<List<String>> allowedConsumerProjects,

  /// Name of network attachment resource used to authorize a producer service to connect a PSC interface to the consumer's VPC. For example: "projects/myProject/regions/myRegion/networkAttachments/myNetworkAttachment". This is required to enable outbound connection on a PSC instance.
  required final pulumi.Input<String> networkAttachmentUri,

  /// Whether a service connection policy is created for the auto connections configured for the instance.
  required final pulumi.Input<bool> pscAutoConnectionPolicyEnabled,

  /// A comma-separated list of networks or a comma-separated list of network-project pairs. Each project in this list is represented by a project number (numeric) or by a project ID (alphanumeric). This allows Private Service Connect connections to be created automatically for the specified networks.
  required final pulumi.Input<
    List<
      GetDatabaseInstancesInstanceSettingIpConfigurationPscConfigPscAutoConnection
    >
  >
  pscAutoConnections,

  /// Whether PSC auto DNS is enabled for this instance.
  required final pulumi.Input<bool> pscAutoDnsEnabled,

  /// Whether PSC connectivity is enabled for this instance.
  required final pulumi.Input<bool> pscEnabled,

  /// Whether PSC write endpoint DNS is enabled for this instance.
  required final pulumi.Input<bool> pscWriteEndpointDnsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedConsumerProjects': allowedConsumerProjects,
      'networkAttachmentUri': networkAttachmentUri,
      'pscAutoConnectionPolicyEnabled': pscAutoConnectionPolicyEnabled,
      'pscAutoConnections':
          pulumi.Input.mapInputValue<
            List<
              GetDatabaseInstancesInstanceSettingIpConfigurationPscConfigPscAutoConnection
            >,
            List<Map<String, dynamic>>
          >(
            pscAutoConnections,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingIpConfigurationPscConfigPscAutoConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pscAutoDnsEnabled': pscAutoDnsEnabled,
      'pscEnabled': pscEnabled,
      'pscWriteEndpointDnsEnabled': pscWriteEndpointDnsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedConsumerProjects: pulumi.decodeInput(
        map['allowedConsumerProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkAttachmentUri: pulumi.decodeInput(
        map['networkAttachmentUri'],
        pulumi.decodeString,
      ),
      pscAutoConnectionPolicyEnabled: pulumi.decodeInput(
        map['pscAutoConnectionPolicyEnabled'],
        pulumi.decodeBool,
      ),
      pscAutoConnections: pulumi.decodeInput(
        map['pscAutoConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingIpConfigurationPscConfigPscAutoConnection
              .fromMap,
        ),
      ),
      pscAutoDnsEnabled: pulumi.decodeInput(
        map['pscAutoDnsEnabled'],
        pulumi.decodeBool,
      ),
      pscEnabled: pulumi.decodeInput(map['pscEnabled'], pulumi.decodeBool),
      pscWriteEndpointDnsEnabled: pulumi.decodeInput(
        map['pscWriteEndpointDnsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
