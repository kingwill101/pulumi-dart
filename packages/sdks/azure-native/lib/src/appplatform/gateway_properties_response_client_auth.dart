// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Client-Certification Authentication.
class GatewayPropertiesResponseClientAuth {
  /// Whether to enable certificate verification or not
  final pulumi.Input<String?>? certificateVerification;

  /// Collection of certificate resource Ids in Azure Spring Apps.
  final pulumi.Input<List<String>?>? certificates;

  /// Creates a new [GatewayPropertiesResponseClientAuth].
  /// [certificateVerification] Whether to enable certificate verification or not
  /// [certificates] Collection of certificate resource Ids in Azure Spring Apps.
  new({pulumi.Input<String?>? certificateVerification, this.certificates})
    : certificateVerification =
          certificateVerification ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateVerification': ?certificateVerification,
      'certificates': ?certificates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateVerification: pulumi.decodeOptionalInput(
        map['certificateVerification'],
        pulumi.decodeString,
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
