// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_appconnectors_v1_app_connector_principal_info_service_account_response.dart';

/// PrincipalInfo represents an Identity oneof.
class const GoogleCloudBeyondcorpAppconnectorsV1AppConnectorPrincipalInfoResponse({
  /// A GCP service account.
  required final pulumi.Input<
    GoogleCloudBeyondcorpAppconnectorsV1AppConnectorPrincipalInfoServiceAccountResponse
  >
  serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccount':
          pulumi.Input.mapInputValue<
            GoogleCloudBeyondcorpAppconnectorsV1AppConnectorPrincipalInfoServiceAccountResponse,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccount: pulumi.decodeObjectInput(
        map['serviceAccount'],
        GoogleCloudBeyondcorpAppconnectorsV1AppConnectorPrincipalInfoServiceAccountResponse
            .fromMap,
      ),
    );
  }
}
