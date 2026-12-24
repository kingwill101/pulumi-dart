// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_salesforce_source_config_exclude_objects.dart';
import 'stream_source_config_salesforce_source_config_include_objects.dart';

class const StreamSourceConfigSalesforceSourceConfig({
  /// Salesforce objects to exclude from the stream.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigSalesforceSourceConfigExcludeObjects?>?
  excludeObjects,

  /// Salesforce objects to retrieve from the source.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigSalesforceSourceConfigIncludeObjects?>?
  includeObjects,

  /// Salesforce objects polling interval. The interval at which new changes will be polled for each object. The duration must be between 5 minutes and 24 hours.
  required final pulumi.Input<String> pollingInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigSalesforceSourceConfigExcludeObjects,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigSalesforceSourceConfigIncludeObjects,
            Map<String, dynamic>
          >(includeObjects, (value) => value.toMap()),
      'pollingInterval': pollingInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeObjects: pulumi.decodeOptionalObjectInput(
        map['excludeObjects'],
        StreamSourceConfigSalesforceSourceConfigExcludeObjects.fromMap,
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        StreamSourceConfigSalesforceSourceConfigIncludeObjects.fromMap,
      ),
      pollingInterval: pulumi.decodeInput(
        map['pollingInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
