// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'curation_endpoint_application_integration_endpoint_details.dart';

class const CurationEndpoint({
  /// The details of the Application Integration endpoint to be triggered for
  /// curation.
  /// Structure is documented below.
  required final pulumi.Input<
    CurationEndpointApplicationIntegrationEndpointDetails
  >
  applicationIntegrationEndpointDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationIntegrationEndpointDetails':
          pulumi.Input.mapInputValue<
            CurationEndpointApplicationIntegrationEndpointDetails,
            Map<String, dynamic>
          >(applicationIntegrationEndpointDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationIntegrationEndpointDetails: pulumi.decodeObjectInput(
        map['applicationIntegrationEndpointDetails'],
        CurationEndpointApplicationIntegrationEndpointDetails.fromMap,
      ),
    );
  }
}
