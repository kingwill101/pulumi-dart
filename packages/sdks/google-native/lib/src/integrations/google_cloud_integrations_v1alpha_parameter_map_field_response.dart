// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_value_type_response.dart';

/// Field represents either the key or value in an entry.
class const GoogleCloudIntegrationsV1alphaParameterMapFieldResponse({
  /// Passing a literal value.
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaValueTypeResponse>
  literalValue,

  /// Referencing one of the Integration variables.
  required final pulumi.Input<String> referenceKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'literalValue':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaValueTypeResponse,
            Map<String, dynamic>
          >(literalValue, (value) => value.toMap()),
      'referenceKey': referenceKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      literalValue: pulumi.decodeObjectInput(
        map['literalValue'],
        GoogleCloudIntegrationsV1alphaValueTypeResponse.fromMap,
      ),
      referenceKey: pulumi.decodeInput(
        map['referenceKey'],
        pulumi.decodeString,
      ),
    );
  }
}
