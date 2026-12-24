import 'package:pulumi/pulumi.dart' as pulumi;

/// The content type header to use for the check. The following configurations result in errors: 1. Content type is specified in both the headers field and the content_type field. 2. Request method is GET and content_type is not TYPE_UNSPECIFIED 3. Request method is POST and content_type is TYPE_UNSPECIFIED. 4. Request method is POST and a "Content-Type" header is provided via headers field. The content_type field should be used instead.
enum HttpCheckContentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  urlEncoded("URL_ENCODED"),
  userProvided("USER_PROVIDED");

  static HttpCheckContentType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "URL_ENCODED" => .urlEncoded,
    "USER_PROVIDED" => .userProvided,
    _ => throw ArgumentError('Unknown HttpCheckContentType value: $value'),
  };
}
