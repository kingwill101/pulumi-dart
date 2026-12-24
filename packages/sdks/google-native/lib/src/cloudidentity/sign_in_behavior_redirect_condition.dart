import 'package:pulumi/pulumi.dart' as pulumi;

/// When to redirect sign-ins to the IdP.
enum SignInBehaviorRedirectCondition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  redirectConditionUnspecified("REDIRECT_CONDITION_UNSPECIFIED"),
  never_("NEVER");

  static SignInBehaviorRedirectCondition fromValue(String value) =>
      switch (value) {
        "REDIRECT_CONDITION_UNSPECIFIED" => .redirectConditionUnspecified,
        "NEVER" => .never_,
        _ => throw ArgumentError(
          'Unknown SignInBehaviorRedirectCondition value: $value',
        ),
      };
}
