import 'package:pulumi/pulumi.dart' as pulumi;

/// Purpose of debug credential.
enum GatewayListDebugCredentialsContractPurpose(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueTracing("tracing");

  static GatewayListDebugCredentialsContractPurpose fromValue(String value) =>
      switch (value) {
        "tracing" => .valueTracing,
        _ => throw ArgumentError(
          'Unknown GatewayListDebugCredentialsContractPurpose value: $value',
        ),
      };
}
