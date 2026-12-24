// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'internet_monitor_internet_measurements_log_delivery_s3_config.dart';

class const InternetMonitorInternetMeasurementsLogDelivery({
  final pulumi.Input<InternetMonitorInternetMeasurementsLogDeliveryS3Config?>?
  s3Config,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Config':
          ?pulumi.Input.mapOptionalInputValue<
            InternetMonitorInternetMeasurementsLogDeliveryS3Config,
            Map<String, dynamic>
          >(s3Config, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Config: pulumi.decodeOptionalObjectInput(
        map['s3Config'],
        InternetMonitorInternetMeasurementsLogDeliveryS3Config.fromMap,
      ),
    );
  }
}
