import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of Ssl predefined policy.
enum ApplicationGatewaySslPolicyName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAppGwSslPolicy20150501("AppGwSslPolicy20150501"),
  valueAppGwSslPolicy20170401("AppGwSslPolicy20170401"),
  valueAppGwSslPolicy20170401S("AppGwSslPolicy20170401S"),
  valueAppGwSslPolicy20220101("AppGwSslPolicy20220101"),
  valueAppGwSslPolicy20220101S("AppGwSslPolicy20220101S");

  static ApplicationGatewaySslPolicyName fromValue(String value) =>
      switch (value) {
        "AppGwSslPolicy20150501" => .valueAppGwSslPolicy20150501,
        "AppGwSslPolicy20170401" => .valueAppGwSslPolicy20170401,
        "AppGwSslPolicy20170401S" => .valueAppGwSslPolicy20170401S,
        "AppGwSslPolicy20220101" => .valueAppGwSslPolicy20220101,
        "AppGwSslPolicy20220101S" => .valueAppGwSslPolicy20220101S,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewaySslPolicyName value: $value',
        ),
      };
}
