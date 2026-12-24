// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceHttpConfigAuthorizationConfigAwsIamConfig({
  /// Signing Amazon Web Services Region for IAM authorization.
  final pulumi.Input<String?>? signingRegion,

  /// Signing service name for IAM authorization.
  final pulumi.Input<String?>? signingServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signingRegion': ?signingRegion,
      'signingServiceName': ?signingServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signingRegion: pulumi.decodeOptionalInput(
        map['signingRegion'],
        pulumi.decodeString,
      ),
      signingServiceName: pulumi.decodeOptionalInput(
        map['signingServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
