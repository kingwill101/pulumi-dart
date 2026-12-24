import 'package:pulumi/pulumi.dart' as pulumi;

/// Format of the Content in which the API is getting imported. New formats can be added in the future
enum ContentFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWadlXml("wadl-xml"),
  valueWadlLinkJson("wadl-link-json"),
  valueSwaggerJson("swagger-json"),
  valueSwaggerLinkJson("swagger-link-json"),
  valueWsdl("wsdl"),
  valueWsdlLink("wsdl-link"),
  valueOpenapi("openapi"),
  valueOpenapiJson("openapi+json"),
  valueOpenapiLink("openapi-link"),
  valueOpenapiJsonLink("openapi+json-link"),
  valueGraphqlLink("graphql-link"),
  valueOdata("odata"),
  valueOdataLink("odata-link"),
  valueGrpc("grpc"),
  valueGrpcLink("grpc-link");

  static ContentFormat fromValue(String value) => switch (value) {
    "wadl-xml" => .valueWadlXml,
    "wadl-link-json" => .valueWadlLinkJson,
    "swagger-json" => .valueSwaggerJson,
    "swagger-link-json" => .valueSwaggerLinkJson,
    "wsdl" => .valueWsdl,
    "wsdl-link" => .valueWsdlLink,
    "openapi" => .valueOpenapi,
    "openapi+json" => .valueOpenapiJson,
    "openapi-link" => .valueOpenapiLink,
    "openapi+json-link" => .valueOpenapiJsonLink,
    "graphql-link" => .valueGraphqlLink,
    "odata" => .valueOdata,
    "odata-link" => .valueOdataLink,
    "grpc" => .valueGrpc,
    "grpc-link" => .valueGrpcLink,
    _ => throw ArgumentError('Unknown ContentFormat value: $value'),
  };
}
