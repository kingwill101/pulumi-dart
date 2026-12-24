// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_import_wsdl_selector.dart';

class const ApiImport({
  /// The format of the content from which the API Definition should be imported. Possible values are: `openapi`, `openapi+json`, `openapi+json-link`, `openapi-link`, `swagger-json`, `swagger-link-json`, `wadl-link-json`, `wadl-xml`, `wsdl` and `wsdl-link`.
  required final pulumi.Input<String> contentFormat,

  /// The Content from which the API Definition should be imported. When a `contentFormat` of `*-link-*` is specified this must be a URL, otherwise this must be defined inline. The URL must be accessible and return a valid document; otherwise, deployment may fail.
  required final pulumi.Input<String> contentValue,

  /// A `wsdlSelector` block as defined below, which allows you to limit the import of a WSDL to only a subset of the document. This can only be specified when `contentFormat` is `wsdl` or `wsdl-link`.
  final pulumi.Input<ApiImportWsdlSelector?>? wsdlSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentFormat': contentFormat,
      'contentValue': contentValue,
      'wsdlSelector':
          ?pulumi.Input.mapOptionalInputValue<
            ApiImportWsdlSelector,
            Map<String, dynamic>
          >(wsdlSelector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentFormat: pulumi.decodeInput(
        map['contentFormat'],
        pulumi.decodeString,
      ),
      contentValue: pulumi.decodeInput(
        map['contentValue'],
        pulumi.decodeString,
      ),
      wsdlSelector: pulumi.decodeOptionalObjectInput(
        map['wsdlSelector'],
        ApiImportWsdlSelector.fromMap,
      ),
    );
  }
}
