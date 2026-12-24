// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_appconnectors_v1alpha_app_connector_principal_info_service_account.dart';

/// PrincipalInfo represents an Identity oneof.
class const GoogleCloudBeyondcorpAppconnectorsV1alphaAppConnectorPrincipalInfo({
  /// A GCP service account.
  final pulumi.Input<
    GoogleCloudBeyondcorpAppconnectorsV1alphaAppConnectorPrincipalInfoServiceAccount?
  >?
  serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudBeyondcorpAppconnectorsV1alphaAppConnectorPrincipalInfoServiceAccount,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        GoogleCloudBeyondcorpAppconnectorsV1alphaAppConnectorPrincipalInfoServiceAccount
            .fromMap,
      ),
    );
  }
}
