// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider_resource_type_response.dart';

/// Resource provider information.
class const ProviderResponse({
  /// The provider ID.
  required final pulumi.Input<String> id,

  /// The namespace of the resource provider.
  final pulumi.Input<String?>? namespace,

  /// The provider authorization consent state.
  final pulumi.Input<String?>? providerAuthorizationConsentState,

  /// The registration policy of the resource provider.
  required final pulumi.Input<String> registrationPolicy,

  /// The registration state of the resource provider.
  required final pulumi.Input<String> registrationState,

  /// The collection of provider resource types.
  required final pulumi.Input<List<ProviderResourceTypeResponse>> resourceTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'namespace': ?namespace,
      'providerAuthorizationConsentState': ?providerAuthorizationConsentState,
      'registrationPolicy': registrationPolicy,
      'registrationState': registrationState,
      'resourceTypes':
          pulumi.Input.mapInputValue<
            List<ProviderResourceTypeResponse>,
            List<Map<String, dynamic>>
          >(
            resourceTypes,
            (value) =>
                pulumi.Input.encodeList<
                  ProviderResourceTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      providerAuthorizationConsentState: pulumi.decodeOptionalInput(
        map['providerAuthorizationConsentState'],
        pulumi.decodeString,
      ),
      registrationPolicy: pulumi.decodeInput(
        map['registrationPolicy'],
        pulumi.decodeString,
      ),
      registrationState: pulumi.decodeInput(
        map['registrationState'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeInput(
        map['resourceTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          ProviderResourceTypeResponse.fromMap,
        ),
      ),
    );
  }
}
