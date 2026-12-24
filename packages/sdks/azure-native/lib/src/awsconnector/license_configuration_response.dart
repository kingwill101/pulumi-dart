// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of LicenseConfiguration
class const LicenseConfigurationResponse({
  /// &lt;p&gt;The Amazon Resource Name (ARN) of the license configuration.&lt;/p&gt;
  final pulumi.Input<String?>? licenseConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseConfigurationArn': ?licenseConfigurationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseConfigurationArn: pulumi.decodeOptionalInput(
        map['licenseConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
