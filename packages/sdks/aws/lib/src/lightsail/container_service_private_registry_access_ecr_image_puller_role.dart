// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerServicePrivateRegistryAccessEcrImagePullerRole({
  /// Whether to activate the role. Defaults to `false`.
  final pulumi.Input<bool?>? isActive,

  /// Principal ARN of the container service. The principal ARN can be used to create a trust relationship between your standard AWS account and your Lightsail container service.
  final pulumi.Input<String?>? principalArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isActive': ?isActive,
      'principalArn': ?principalArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isActive: pulumi.decodeOptionalInput(map['isActive'], pulumi.decodeBool),
      principalArn: pulumi.decodeOptionalInput(
        map['principalArn'],
        pulumi.decodeString,
      ),
    );
  }
}
