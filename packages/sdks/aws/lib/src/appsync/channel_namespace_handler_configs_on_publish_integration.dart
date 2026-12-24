// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_namespace_handler_configs_on_publish_integration_lambda_config.dart';

class const ChannelNamespaceHandlerConfigsOnPublishIntegration({
  /// Unique name of the data source that has been configured on the API.
  required final pulumi.Input<String> dataSourceName,

  /// Configuration for a Lambda data source. See `lambdaConfig` below.
  final pulumi.Input<
    ChannelNamespaceHandlerConfigsOnPublishIntegrationLambdaConfig?
  >?
  lambdaConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceName': dataSourceName,
      'lambdaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelNamespaceHandlerConfigsOnPublishIntegrationLambdaConfig,
            Map<String, dynamic>
          >(lambdaConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceName: pulumi.decodeInput(
        map['dataSourceName'],
        pulumi.decodeString,
      ),
      lambdaConfig: pulumi.decodeOptionalObjectInput(
        map['lambdaConfig'],
        ChannelNamespaceHandlerConfigsOnPublishIntegrationLambdaConfig.fromMap,
      ),
    );
  }
}
