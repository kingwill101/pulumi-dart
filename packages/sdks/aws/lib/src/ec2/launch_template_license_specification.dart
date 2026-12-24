// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchTemplateLicenseSpecification({
  /// ARN of the license configuration.
  required final pulumi.Input<String> licenseConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseConfigurationArn': licenseConfigurationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseConfigurationArn: pulumi.decodeInput(
        map['licenseConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
