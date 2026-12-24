import 'package:pulumi/pulumi.dart' as pulumi;

enum ExtensionChainExtensionSupportedEventsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  eventTypeUnspecified("EVENT_TYPE_UNSPECIFIED"),
  requestHeaders("REQUEST_HEADERS"),
  requestBody("REQUEST_BODY"),
  responseHeaders("RESPONSE_HEADERS"),
  responseBody("RESPONSE_BODY");

  static ExtensionChainExtensionSupportedEventsItem fromValue(String value) =>
      switch (value) {
        "EVENT_TYPE_UNSPECIFIED" => .eventTypeUnspecified,
        "REQUEST_HEADERS" => .requestHeaders,
        "REQUEST_BODY" => .requestBody,
        "RESPONSE_HEADERS" => .responseHeaders,
        "RESPONSE_BODY" => .responseBody,
        _ => throw ArgumentError(
          'Unknown ExtensionChainExtensionSupportedEventsItem value: $value',
        ),
      };
}
