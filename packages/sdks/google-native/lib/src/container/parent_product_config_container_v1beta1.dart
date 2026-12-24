// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ParentProductConfig is the configuration of the parent product of the cluster. This field is used by Google internal products that are built on top of a GKE cluster and take the ownership of the cluster.
class const ParentProductConfigContainerV1beta1({
  /// Labels contain the configuration of the parent product.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the parent product associated with the cluster.
  final pulumi.Input<String?>? productName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': ?labels, 'productName': ?productName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      productName: pulumi.decodeOptionalInput(
        map['productName'],
        pulumi.decodeString,
      ),
    );
  }
}
