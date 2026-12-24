// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_custom_job_job_spec_psc_interface_config_dns_peering_config.dart';

class const AiCustomJobJobSpecPscInterfaceConfig({
  /// DNS peering config for the PSC interface.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiCustomJobJobSpecPscInterfaceConfigDnsPeeringConfig>?
  >?
  dnsPeeringConfigs,

  /// The name of the attachment to connect to.
  final pulumi.Input<String?>? networkAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsPeeringConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiCustomJobJobSpecPscInterfaceConfigDnsPeeringConfig>,
            List<Map<String, dynamic>>
          >(
            dnsPeeringConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AiCustomJobJobSpecPscInterfaceConfigDnsPeeringConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkAttachment': ?networkAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsPeeringConfigs: pulumi.decodeOptionalInput(
        map['dnsPeeringConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiCustomJobJobSpecPscInterfaceConfigDnsPeeringConfig.fromMap,
        ),
      ),
      networkAttachment: pulumi.decodeOptionalInput(
        map['networkAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
