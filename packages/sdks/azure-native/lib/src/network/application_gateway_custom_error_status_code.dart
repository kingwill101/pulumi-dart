import 'package:pulumi/pulumi.dart' as pulumi;

/// Status code of the application gateway custom error.
enum ApplicationGatewayCustomErrorStatusCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttpStatus400("HttpStatus400"),
  valueHttpStatus403("HttpStatus403"),
  valueHttpStatus404("HttpStatus404"),
  valueHttpStatus405("HttpStatus405"),
  valueHttpStatus408("HttpStatus408"),
  valueHttpStatus500("HttpStatus500"),
  valueHttpStatus502("HttpStatus502"),
  valueHttpStatus503("HttpStatus503"),
  valueHttpStatus504("HttpStatus504");

  static ApplicationGatewayCustomErrorStatusCode fromValue(String value) =>
      switch (value) {
        "HttpStatus400" => .valueHttpStatus400,
        "HttpStatus403" => .valueHttpStatus403,
        "HttpStatus404" => .valueHttpStatus404,
        "HttpStatus405" => .valueHttpStatus405,
        "HttpStatus408" => .valueHttpStatus408,
        "HttpStatus500" => .valueHttpStatus500,
        "HttpStatus502" => .valueHttpStatus502,
        "HttpStatus503" => .valueHttpStatus503,
        "HttpStatus504" => .valueHttpStatus504,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewayCustomErrorStatusCode value: $value',
        ),
      };
}
