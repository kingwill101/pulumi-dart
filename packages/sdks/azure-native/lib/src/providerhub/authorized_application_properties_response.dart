// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_data_authorization_response.dart';
import 'application_provider_authorization_response.dart';

class const AuthorizedApplicationPropertiesResponse({
  /// The authorizations that determine the level of data access permissions on the specified resource types.
  final pulumi.Input<List<ApplicationDataAuthorizationResponse>?>?
  dataAuthorizations,
  final pulumi.Input<ApplicationProviderAuthorizationResponse?>?
  providerAuthorization,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationDataAuthorizationResponse>,
            List<Map<String, dynamic>>
          >(
            dataAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationDataAuthorizationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'providerAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationProviderAuthorizationResponse,
            Map<String, dynamic>
          >(providerAuthorization, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAuthorizations: pulumi.decodeOptionalInput(
        map['dataAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationDataAuthorizationResponse.fromMap,
        ),
      ),
      providerAuthorization: pulumi.decodeOptionalObjectInput(
        map['providerAuthorization'],
        ApplicationProviderAuthorizationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
