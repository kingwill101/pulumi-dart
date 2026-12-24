// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_token_authentication_response.dart';

/// The Docker Hub connector environment data
class const DockerHubEnvironmentDataResponse({
  /// The Docker Hub organization authentication details
  final pulumi.Input<AccessTokenAuthenticationResponse?>? authentication,

  /// The type of the environment data.
  /// Expected value is 'DockerHubOrganization'.
  required final pulumi.Input<String> environmentType,

  /// Scan interval in hours (value should be between 1-hour to 24-hours)
  final pulumi.Input<double?>? scanInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            AccessTokenAuthenticationResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'environmentType': environmentType,
      'scanInterval': ?scanInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        AccessTokenAuthenticationResponse.fromMap,
      ),
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      scanInterval: pulumi.decodeOptionalInput(
        map['scanInterval'],
        pulumi.decodeNumber,
      ),
    );
  }
}
