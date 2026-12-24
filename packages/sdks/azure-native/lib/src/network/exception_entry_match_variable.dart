import 'package:pulumi/pulumi.dart' as pulumi;

/// The variable on which we evaluate the exception condition
enum ExceptionEntryMatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRequestURI("RequestURI"),
  valueRemoteAddr("RemoteAddr"),
  valueRequestHeader("RequestHeader");

  static ExceptionEntryMatchVariable fromValue(String value) => switch (value) {
    "RequestURI" => .valueRequestURI,
    "RemoteAddr" => .valueRemoteAddr,
    "RequestHeader" => .valueRequestHeader,
    _ => throw ArgumentError(
      'Unknown ExceptionEntryMatchVariable value: $value',
    ),
  };
}
