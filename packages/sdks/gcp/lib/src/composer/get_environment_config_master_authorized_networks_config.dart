// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_config_master_authorized_networks_config_cidr_block.dart';

class const GetEnvironmentConfigMasterAuthorizedNetworksConfig({
  /// cidr_blocks define up to 50 external networks that could access Kubernetes master through HTTPS.
  required final pulumi.Input<
    List<GetEnvironmentConfigMasterAuthorizedNetworksConfigCidrBlock>
  >
  cidrBlocks,

  /// Whether or not master authorized networks is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigMasterAuthorizedNetworksConfigCidrBlock>,
            List<Map<String, dynamic>>
          >(
            cidrBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigMasterAuthorizedNetworksConfigCidrBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigMasterAuthorizedNetworksConfigCidrBlock.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
