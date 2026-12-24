// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceNetworkConfigurationIngressConfiguration({
  /// Whether your App Runner service is publicly accessible. To make the service publicly accessible set it to `true`. To make the service privately accessible, from only within an Amazon VPC, set it to `false`.
  final pulumi.Input<bool?>? isPubliclyAccessible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isPubliclyAccessible': ?isPubliclyAccessible};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isPubliclyAccessible: pulumi.decodeOptionalInput(
        map['isPubliclyAccessible'],
        pulumi.decodeBool,
      ),
    );
  }
}
