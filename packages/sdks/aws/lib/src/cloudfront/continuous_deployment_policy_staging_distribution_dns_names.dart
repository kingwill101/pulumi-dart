// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContinuousDeploymentPolicyStagingDistributionDnsNames({
  /// A list of CloudFront domain names for the staging distribution.
  final pulumi.Input<List<String>?>? items,

  /// Number of CloudFront domain names in the staging distribution.
  required final pulumi.Input<int> quantity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'items': ?items, 'quantity': quantity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      quantity: pulumi.decodeInput(map['quantity'], pulumi.decodeInt),
    );
  }
}
