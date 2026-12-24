// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [PRIVATE FIELD] Config for pod CIDR size overprovisioning.
class const PodCIDROverprovisionConfigResponseContainerV1beta1({
  /// Whether Pod CIDR overprovisioning is disabled. Note: Pod CIDR overprovisioning is enabled by default.
  required final pulumi.Input<bool> disable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disable': disable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(disable: pulumi.decodeInput(map['disable'], pulumi.decodeBool));
  }
}
