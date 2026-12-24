// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscriber_source_aws_log_source_resource.dart';
import 'subscriber_source_custom_log_source_resource.dart';

class const SubscriberSource({
  /// Amazon Security Lake supports log and event collection for natively supported AWS services. See `awsLogSourceResource` Block below.
  final pulumi.Input<SubscriberSourceAwsLogSourceResource?>?
  awsLogSourceResource,

  /// Amazon Security Lake supports custom source types. See `customLogSourceResource` Block below.
  final pulumi.Input<SubscriberSourceCustomLogSourceResource?>?
  customLogSourceResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsLogSourceResource':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriberSourceAwsLogSourceResource,
            Map<String, dynamic>
          >(awsLogSourceResource, (value) => value.toMap()),
      'customLogSourceResource':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriberSourceCustomLogSourceResource,
            Map<String, dynamic>
          >(customLogSourceResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsLogSourceResource: pulumi.decodeOptionalObjectInput(
        map['awsLogSourceResource'],
        SubscriberSourceAwsLogSourceResource.fromMap,
      ),
      customLogSourceResource: pulumi.decodeOptionalObjectInput(
        map['customLogSourceResource'],
        SubscriberSourceCustomLogSourceResource.fromMap,
      ),
    );
  }
}
