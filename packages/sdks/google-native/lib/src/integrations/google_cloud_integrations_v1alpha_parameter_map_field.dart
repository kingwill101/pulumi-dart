// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_value_type.dart';

/// Field represents either the key or value in an entry.
class const GoogleCloudIntegrationsV1alphaParameterMapField({
  /// Passing a literal value.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaValueType?>? literalValue,

  /// Referencing one of the Integration variables.
  final pulumi.Input<String?>? referenceKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'literalValue':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaValueType,
            Map<String, dynamic>
          >(literalValue, (value) => value.toMap()),
      'referenceKey': ?referenceKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      literalValue: pulumi.decodeOptionalObjectInput(
        map['literalValue'],
        GoogleCloudIntegrationsV1alphaValueType.fromMap,
      ),
      referenceKey: pulumi.decodeOptionalInput(
        map['referenceKey'],
        pulumi.decodeString,
      ),
    );
  }
}
