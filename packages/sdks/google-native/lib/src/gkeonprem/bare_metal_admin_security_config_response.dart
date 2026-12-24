// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_response.dart';

/// Specifies the security related settings for the bare metal admin cluster.
class const BareMetalAdminSecurityConfigResponse({
  /// Configures user access to the admin cluster.
  required final pulumi.Input<AuthorizationResponse> authorization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          pulumi.Input.mapInputValue<
            AuthorizationResponse,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeObjectInput(
        map['authorization'],
        AuthorizationResponse.fromMap,
      ),
    );
  }
}
