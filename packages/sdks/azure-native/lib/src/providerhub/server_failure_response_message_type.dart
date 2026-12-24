import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of server failure response message.
enum ServerFailureResponseMessageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  outageReporting("OutageReporting");

  static ServerFailureResponseMessageType fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .notSpecified,
        "OutageReporting" => .outageReporting,
        _ => throw ArgumentError(
          'Unknown ServerFailureResponseMessageType value: $value',
        ),
      };
}
