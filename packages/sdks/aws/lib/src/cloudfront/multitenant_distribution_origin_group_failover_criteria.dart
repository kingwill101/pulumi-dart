// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionOriginGroupFailoverCriteria({
  /// List of HTTP status codes that trigger a failover to the secondary origin.
  required final pulumi.Input<List<int>> statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'statusCodes': statusCodes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusCodes: pulumi.decodeInput(
        map['statusCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
