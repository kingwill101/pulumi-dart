// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration_web_configuration_source_configuration_url_configuration_seed_url.dart';

class const AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfigurationUrlConfiguration({
  /// List of one or more seed URLs to crawl. See `seedUrls` Block for details.
  final pulumi.Input<
    List<
      AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfigurationUrlConfigurationSeedUrl
    >?
  >?
  seedUrls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'seedUrls':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfigurationUrlConfigurationSeedUrl
            >,
            List<Map<String, dynamic>>
          >(
            seedUrls,
            (value) =>
                pulumi.Input.encodeList<
                  AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfigurationUrlConfigurationSeedUrl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      seedUrls: pulumi.decodeOptionalInput(
        map['seedUrls'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfigurationUrlConfigurationSeedUrl
              .fromMap,
        ),
      ),
    );
  }
}
