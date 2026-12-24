// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_cluster_log_delivery_configuration_s3_configuration.dart';

class const DbClusterLogDeliveryConfiguration({
  /// Configuration for S3 bucket log delivery.
  final pulumi.Input<DbClusterLogDeliveryConfigurationS3Configuration?>?
  s3Configuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Configuration':
          ?pulumi.Input.mapOptionalInputValue<
            DbClusterLogDeliveryConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Configuration: pulumi.decodeOptionalObjectInput(
        map['s3Configuration'],
        DbClusterLogDeliveryConfigurationS3Configuration.fromMap,
      ),
    );
  }
}
