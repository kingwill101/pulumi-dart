import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the authentication type.
enum ServiceBusAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueSharedAccessKey("SharedAccessKey");

  static ServiceBusAuthenticationType fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .valueNotSpecified,
        "SharedAccessKey" => .valueSharedAccessKey,
        _ => throw ArgumentError(
          'Unknown ServiceBusAuthenticationType value: $value',
        ),
      };
}
