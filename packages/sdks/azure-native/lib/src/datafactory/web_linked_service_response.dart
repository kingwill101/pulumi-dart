import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'web_anonymous_authentication_response.dart';
import 'web_basic_authentication_response.dart';
import 'web_client_certificate_authentication_response.dart';

/// Web linked service.
class const WebLinkedServiceResponse({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Type of linked service.
  /// Expected value is 'Web'.
  required final pulumi.Input<String> type,

  /// Web linked service properties.
  required final pulumi.Input<dynamic> typeProperties,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [typeProperties].
  pulumi.Output<WebLinkedServiceResponseTypePropertiesUnion>
  get typePropertiesValue =>
      pulumi.decodeUnionInput<WebLinkedServiceResponseTypePropertiesUnion>(
        typeProperties,
        WebLinkedServiceResponseTypePropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecificationResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'typeProperties': typeProperties,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      typeProperties: pulumi.decodeInput(
        map['typeProperties'],
        (value) => value,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'authenticationType' wire property.
sealed class WebLinkedServiceResponseTypePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebLinkedServiceResponseTypePropertiesUnion item => item,
    WebAnonymousAuthenticationResponse item =>
      WebLinkedServiceResponseTypePropertiesUnionAsWebAnonymousAuthenticationResponse(
        item,
      ),
    WebBasicAuthenticationResponse item =>
      WebLinkedServiceResponseTypePropertiesUnionAsWebBasicAuthenticationResponse(
        item,
      ),
    WebClientCertificateAuthenticationResponse item =>
      WebLinkedServiceResponseTypePropertiesUnionAsWebClientCertificateAuthenticationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WebLinkedServiceResponseTypePropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebLinkedServiceResponseTypePropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['authenticationType']) {
    'Anonymous' =>
      WebLinkedServiceResponseTypePropertiesUnionAsWebAnonymousAuthenticationResponse(
        WebAnonymousAuthenticationResponse.fromMap(map),
      ),
    'Basic' =>
      WebLinkedServiceResponseTypePropertiesUnionAsWebBasicAuthenticationResponse(
        WebBasicAuthenticationResponse.fromMap(map),
      ),
    'ClientCertificate' =>
      WebLinkedServiceResponseTypePropertiesUnionAsWebClientCertificateAuthenticationResponse(
        WebClientCertificateAuthenticationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WebLinkedServiceResponseTypePropertiesUnion discriminator',
    ),
  };
}

final class const WebLinkedServiceResponseTypePropertiesUnionAsWebAnonymousAuthenticationResponse(
  final WebAnonymousAuthenticationResponse value,
) extends WebLinkedServiceResponseTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authenticationType': 'Anonymous',
    ...value.toMap(),
  };
}

final class const WebLinkedServiceResponseTypePropertiesUnionAsWebBasicAuthenticationResponse(
  final WebBasicAuthenticationResponse value,
) extends WebLinkedServiceResponseTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authenticationType': 'Basic',
    ...value.toMap(),
  };
}

final class const WebLinkedServiceResponseTypePropertiesUnionAsWebClientCertificateAuthenticationResponse(
  final WebClientCertificateAuthenticationResponse value,
) extends WebLinkedServiceResponseTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authenticationType': 'ClientCertificate',
    ...value.toMap(),
  };
}
