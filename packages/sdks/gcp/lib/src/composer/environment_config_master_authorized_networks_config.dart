// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config_master_authorized_networks_config_cidr_block.dart';

class const EnvironmentConfigMasterAuthorizedNetworksConfig({
  /// cidr_blocks define up to 50 external networks that could access Kubernetes master through HTTPS.
  final pulumi.Input<
    List<EnvironmentConfigMasterAuthorizedNetworksConfigCidrBlock>?
  >?
  cidrBlocks,

  /// Whether or not master authorized networks is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentConfigMasterAuthorizedNetworksConfigCidrBlock>,
            List<Map<String, dynamic>>
          >(
            cidrBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentConfigMasterAuthorizedNetworksConfigCidrBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeOptionalInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentConfigMasterAuthorizedNetworksConfigCidrBlock.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
