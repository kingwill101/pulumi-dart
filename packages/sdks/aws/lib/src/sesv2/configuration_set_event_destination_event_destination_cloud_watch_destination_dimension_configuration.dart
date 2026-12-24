// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetEventDestinationEventDestinationCloudWatchDestinationDimensionConfiguration({
  /// Default value of the dimension that is published to Amazon CloudWatch if you don't provide the value of the dimension when you send an email.
  required final pulumi.Input<String> defaultDimensionValue,

  /// Name of an Amazon CloudWatch dimension associated with an email sending metric.
  required final pulumi.Input<String> dimensionName,

  /// Location where the Amazon SES API v2 finds the value of a dimension to publish to Amazon CloudWatch. Valid values: `MESSAGE_TAG`, `EMAIL_HEADER`, `LINK_TAG`.
  required final pulumi.Input<String> dimensionValueSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDimensionValue': defaultDimensionValue,
      'dimensionName': dimensionName,
      'dimensionValueSource': dimensionValueSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDimensionValue: pulumi.decodeInput(
        map['defaultDimensionValue'],
        pulumi.decodeString,
      ),
      dimensionName: pulumi.decodeInput(
        map['dimensionName'],
        pulumi.decodeString,
      ),
      dimensionValueSource: pulumi.decodeInput(
        map['dimensionValueSource'],
        pulumi.decodeString,
      ),
    );
  }
}
