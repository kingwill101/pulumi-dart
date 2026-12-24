import 'package:pulumi/pulumi.dart' as pulumi;

/// The WSDL import method
enum WsdlImportMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueSoapToRest("SoapToRest"),
  valueSoapPassThrough("SoapPassThrough");

  static WsdlImportMethod fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "SoapToRest" => .valueSoapToRest,
    "SoapPassThrough" => .valueSoapPassThrough,
    _ => throw ArgumentError('Unknown WsdlImportMethod value: $value'),
  };
}
