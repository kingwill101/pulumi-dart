import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Actions.
enum WebApplicationFirewallAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueBlock("Block"),
  valueLog("Log"),
  valueJSChallenge("JSChallenge");

  static WebApplicationFirewallAction fromValue(String value) =>
      switch (value) {
        "Allow" => .valueAllow,
        "Block" => .valueBlock,
        "Log" => .valueLog,
        "JSChallenge" => .valueJSChallenge,
        _ => throw ArgumentError(
          'Unknown WebApplicationFirewallAction value: $value',
        ),
      };
}
