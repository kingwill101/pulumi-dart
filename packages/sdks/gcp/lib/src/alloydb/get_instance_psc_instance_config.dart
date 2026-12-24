// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_psc_instance_config_psc_auto_connection.dart';
import 'get_instance_psc_instance_config_psc_interface_config.dart';

class const GetInstancePscInstanceConfig({
  /// List of consumer projects that are allowed to create PSC endpoints to service-attachments to this instance.
  /// These should be specified as project numbers only.
  required final pulumi.Input<List<String>> allowedConsumerProjects,

  /// Configurations for setting up PSC service automation.
  required final pulumi.Input<
    List<GetInstancePscInstanceConfigPscAutoConnection>
  >
  pscAutoConnections,

  /// The DNS name of the instance for PSC connectivity.
  /// Name convention: &lt;uid&gt;.&lt;uid&gt;.&lt;region&gt;.alloydb-psc.goog
  required final pulumi.Input<String> pscDnsName,

  /// Configurations for setting up PSC interfaces attached to the instance
  /// which are used for outbound connectivity. Currently, AlloyDB supports only 0 or 1 PSC interface.
  required final pulumi.Input<
    List<GetInstancePscInstanceConfigPscInterfaceConfig>
  >
  pscInterfaceConfigs,

  /// The service attachment created when Private Service Connect (PSC) is enabled for the instance.
  /// The name of the resource will be in the format of
  /// 'projects/&lt;alloydb-tenant-project-number&gt;/regions/&lt;region-name&gt;/serviceAttachments/&lt;service-attachment-name&gt;'
  required final pulumi.Input<String> serviceAttachmentLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedConsumerProjects': allowedConsumerProjects,
      'pscAutoConnections':
          pulumi.Input.mapInputValue<
            List<GetInstancePscInstanceConfigPscAutoConnection>,
            List<Map<String, dynamic>>
          >(
            pscAutoConnections,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstancePscInstanceConfigPscAutoConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pscDnsName': pscDnsName,
      'pscInterfaceConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstancePscInstanceConfigPscInterfaceConfig>,
            List<Map<String, dynamic>>
          >(
            pscInterfaceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstancePscInstanceConfigPscInterfaceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAttachmentLink': serviceAttachmentLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedConsumerProjects: pulumi.decodeInput(
        map['allowedConsumerProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pscAutoConnections: pulumi.decodeInput(
        map['pscAutoConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePscInstanceConfigPscAutoConnection.fromMap,
        ),
      ),
      pscDnsName: pulumi.decodeInput(map['pscDnsName'], pulumi.decodeString),
      pscInterfaceConfigs: pulumi.decodeInput(
        map['pscInterfaceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePscInstanceConfigPscInterfaceConfig.fromMap,
        ),
      ),
      serviceAttachmentLink: pulumi.decodeInput(
        map['serviceAttachmentLink'],
        pulumi.decodeString,
      ),
    );
  }
}
