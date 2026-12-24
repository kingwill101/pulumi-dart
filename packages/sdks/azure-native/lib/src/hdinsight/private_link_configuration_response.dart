// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfiguration_response.dart';

/// The private link configuration.
class const PrivateLinkConfigurationResponse({
  /// The HDInsight private linkable sub-resource name to apply the private link configuration to. For example, 'headnode', 'gateway', 'edgenode'.
  required final pulumi.Input<String> groupId,

  /// The private link configuration id.
  required final pulumi.Input<String> id,

  /// The IP configurations for the private link service.
  required final pulumi.Input<List<IPConfigurationResponse>> ipConfigurations,

  /// The name of private link configuration.
  required final pulumi.Input<String> name,

  /// The private link configuration provisioning state, which only appears in the response.
  required final pulumi.Input<String> provisioningState,

  /// The type of the private link configuration.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': groupId,
      'id': id,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<IPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  IPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, IPConfigurationResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
