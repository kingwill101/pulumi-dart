// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_instance_log_delivery_configuration_s3_configuration.dart';

class const DbInstanceLogDeliveryConfiguration({
  /// Configuration for S3 bucket log delivery.
  final pulumi.Input<DbInstanceLogDeliveryConfigurationS3Configuration?>?
  s3Configuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Configuration':
          ?pulumi.Input.mapOptionalInputValue<
            DbInstanceLogDeliveryConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Configuration: pulumi.decodeOptionalObjectInput(
        map['s3Configuration'],
        DbInstanceLogDeliveryConfigurationS3Configuration.fromMap,
      ),
    );
  }
}
