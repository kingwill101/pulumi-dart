// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_enrichment_parameters_http_parameters.dart';

class const PipeEnrichmentParameters({
  /// HTTP parameters to use when the target is an API Gateway REST endpoint or EventBridge ApiDestination. If you specify an API Gateway REST API or EventBridge ApiDestination as a target, you can use this parameter to specify headers, path parameters, and query string keys/values as part of your target invoking request. If you're using ApiDestinations, the corresponding Connection can also have these values configured. In case of any conflicting keys, values from the Connection take precedence. See `enrichment_parameters.http_parameters` Block for details.
  final pulumi.Input<PipeEnrichmentParametersHttpParameters?>? httpParameters,

  /// Valid JSON text passed to the target. In this case, nothing from the event itself is passed to the target. Maximum length of 8192 characters.
  final pulumi.Input<String?>? inputTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeEnrichmentParametersHttpParameters,
            Map<String, dynamic>
          >(httpParameters, (value) => value.toMap()),
      'inputTemplate': ?inputTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpParameters: pulumi.decodeOptionalObjectInput(
        map['httpParameters'],
        PipeEnrichmentParametersHttpParameters.fromMap,
      ),
      inputTemplate: pulumi.decodeOptionalInput(
        map['inputTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
