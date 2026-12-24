// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNodeSpecServiceDiscoveryAwsCloudMap({
  /// String map that contains attributes with values that you can use to filter instances by any custom attribute that you specified when you registered the instance.
  required final pulumi.Input<Map<String, String>> attributes,

  /// Name of the AWS Cloud Map namespace to use.
  required final pulumi.Input<String> namespaceName,

  /// Name of the AWS Cloud Map service to use.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': attributes,
      'namespaceName': namespaceName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
