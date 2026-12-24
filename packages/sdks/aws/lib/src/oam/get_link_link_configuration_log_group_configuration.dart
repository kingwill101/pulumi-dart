// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLinkLinkConfigurationLogGroupConfiguration({
  /// Filter string that specifies  which metrics are to be shared with the monitoring account. See [MetricConfiguration](https://docs.aws.amazon.com/OAM/latest/APIReference/API_MetricConfiguration.html) for details.
  required final pulumi.Input<String> filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filter': filter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(filter: pulumi.decodeInput(map['filter'], pulumi.decodeString));
  }
}
