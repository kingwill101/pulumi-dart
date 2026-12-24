// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_configuration_web_crawler_configuration_authentication_configuration_basic_authentication.dart';

class const DataSourceConfigurationWebCrawlerConfigurationAuthenticationConfiguration({
  /// List of configuration information that's required to connect to and crawl a website host using basic authentication credentials. The list includes the name and port number of the website host. Detailed below.
  final pulumi.Input<
    List<
      DataSourceConfigurationWebCrawlerConfigurationAuthenticationConfigurationBasicAuthentication
    >?
  >?
  basicAuthentications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuthentications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataSourceConfigurationWebCrawlerConfigurationAuthenticationConfigurationBasicAuthentication
            >,
            List<Map<String, dynamic>>
          >(
            basicAuthentications,
            (value) =>
                pulumi.Input.encodeList<
                  DataSourceConfigurationWebCrawlerConfigurationAuthenticationConfigurationBasicAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuthentications: pulumi.decodeOptionalInput(
        map['basicAuthentications'],
        (value) => pulumi.decodeObjectList(
          value,
          DataSourceConfigurationWebCrawlerConfigurationAuthenticationConfigurationBasicAuthentication
              .fromMap,
        ),
      ),
    );
  }
}
