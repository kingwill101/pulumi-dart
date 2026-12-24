// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGceSetupConfidentialInstanceConfig({
  /// Defines the type of technology used by the confidential instance.
  /// Possible values are: `SEV`.
  final pulumi.Input<String?>? confidentialInstanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialInstanceType': ?confidentialInstanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialInstanceType: pulumi.decodeOptionalInput(
        map['confidentialInstanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
