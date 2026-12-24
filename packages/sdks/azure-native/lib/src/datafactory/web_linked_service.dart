import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_reference.dart';
import 'parameter_specification.dart';
import 'web_anonymous_authentication.dart';
import 'web_basic_authentication.dart';
import 'web_client_certificate_authentication.dart';

/// Web linked service.
class const WebLinkedService({
  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Type of linked service.
  /// Expected value is 'Web'.
  required final pulumi.Input<String> type,

  /// Web linked service properties.
  required final pulumi.Input<dynamic> typeProperties,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [typeProperties].
  pulumi.Output<WebLinkedServiceTypePropertiesUnion> get typePropertiesValue =>
      pulumi.decodeUnionInput<WebLinkedServiceTypePropertiesUnion>(
        typeProperties,
        WebLinkedServiceTypePropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'description': ?description,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecification,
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
        IntegrationRuntimeReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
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
sealed class WebLinkedServiceTypePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebLinkedServiceTypePropertiesUnion item => item,
    WebAnonymousAuthentication item =>
      WebLinkedServiceTypePropertiesUnionAsWebAnonymousAuthentication(item),
    WebBasicAuthentication item =>
      WebLinkedServiceTypePropertiesUnionAsWebBasicAuthentication(item),
    WebClientCertificateAuthentication item =>
      WebLinkedServiceTypePropertiesUnionAsWebClientCertificateAuthentication(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WebLinkedServiceTypePropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebLinkedServiceTypePropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['authenticationType']) {
    'Anonymous' =>
      WebLinkedServiceTypePropertiesUnionAsWebAnonymousAuthentication(
        WebAnonymousAuthentication.fromMap(map),
      ),
    'Basic' => WebLinkedServiceTypePropertiesUnionAsWebBasicAuthentication(
      WebBasicAuthentication.fromMap(map),
    ),
    'ClientCertificate' =>
      WebLinkedServiceTypePropertiesUnionAsWebClientCertificateAuthentication(
        WebClientCertificateAuthentication.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WebLinkedServiceTypePropertiesUnion discriminator',
    ),
  };
}

final class const WebLinkedServiceTypePropertiesUnionAsWebAnonymousAuthentication(
  final WebAnonymousAuthentication value,
) extends WebLinkedServiceTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authenticationType': 'Anonymous',
    ...value.toMap(),
  };
}

final class const WebLinkedServiceTypePropertiesUnionAsWebBasicAuthentication(
  final WebBasicAuthentication value,
) extends WebLinkedServiceTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authenticationType': 'Basic',
    ...value.toMap(),
  };
}

final class const WebLinkedServiceTypePropertiesUnionAsWebClientCertificateAuthentication(
  final WebClientCertificateAuthentication value,
) extends WebLinkedServiceTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authenticationType': 'ClientCertificate',
    ...value.toMap(),
  };
}
