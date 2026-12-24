// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_salesforce_data_cloud_cross_cloud_cache_options.dart';

class const ConnectionSalesforceDataCloud({
  /// Configuration options for cross-cloud caching of data and metadata files.
  /// Structure is documented below.
  required final pulumi.Input<
    ConnectionSalesforceDataCloudCrossCloudCacheOptions
  >
  crossCloudCacheOptions,

  /// (Output)
  /// A unique Google-owned and Google-generated service account identity for the connection.
  final pulumi.Input<String?>? identity,

  /// The URL to the user's Salesforce Data Cloud instance.
  required final pulumi.Input<String> instanceUri,

  /// The ID of the user's Salesforce tenant.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossCloudCacheOptions':
          pulumi.Input.mapInputValue<
            ConnectionSalesforceDataCloudCrossCloudCacheOptions,
            Map<String, dynamic>
          >(crossCloudCacheOptions, (value) => value.toMap()),
      'identity': ?identity,
      'instanceUri': instanceUri,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossCloudCacheOptions: pulumi.decodeObjectInput(
        map['crossCloudCacheOptions'],
        ConnectionSalesforceDataCloudCrossCloudCacheOptions.fromMap,
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      instanceUri: pulumi.decodeInput(map['instanceUri'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
